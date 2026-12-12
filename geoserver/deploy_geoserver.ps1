$ErrorActionPreference = "Stop"

# --- CONFIGURATIE (In OTAP vervang je dit door GitHub Secrets / Env Vars) ---
$gsUrl      = "http://localhost:8080/geoserver/rest"
$gsUser     = "admin"
$gsPass     = "geoserver"
$workspace  = "gemeente"
$datastore  = "postgis_geodb"
$pgHost     = "postgis" # De docker-compose servicenaam!
$pgPort     = "5432"
$pgDb       = "geodb"
$pgUser     = "geouser"
$pgPass     = "geopassword"

# Authenticatie header opbouwen
$pair = "$($gsUser):$($gsPass)"
$encodedCreds = [System.Convert]::ToBase64String([System.Text.Encoding]::ASCII.GetBytes($pair))
$headers = @{ Authorization = "Basic $encodedCreds" }

# 1. WORKSPACE AANMAKEN (indien nog niet aanwezig)
Write-Host "1. Controleren/aanmaken workspace '$workspace'..."
try {
    Invoke-RestMethod -Uri "$gsUrl/workspaces/$workspace.json" -Method Get -Headers $headers | Out-Null
    Write-Host "   Workspace bestaat al."
} catch {
    $wsBody = @{ workspace = @{ name = $workspace } } | ConvertTo-Json
    Invoke-RestMethod -Uri "$gsUrl/workspaces" -Method Post -Headers $headers -ContentType "application/json" -Body $wsBody | Out-Null
    Write-Host "   Workspace aangemaakt."
}

# 2. POSTGIS DATASTORE KOPPELEN (indien nog niet aanwezig)
Write-Host "2. Controleren/koppelen PostGIS datastore '$datastore'..."
try {
    Invoke-RestMethod -Uri "$gsUrl/workspaces/$workspace/datastores/$datastore.json" -Method Get -Headers $headers | Out-Null
    Write-Host "   Datastore bestaat al."
} catch {
    $dsBody = @{
        dataStore = @{
            name = $datastore
            connectionParameters = @{
                entry = @(
                    @{ "@key" = "host"; "$" = $pgHost },
                    @{ "@key" = "port"; "$" = $pgPort },
                    @{ "@key" = "database"; "$" = $pgDb },
                    @{ "@key" = "user"; "$" = $pgUser },
                    @{ "@key" = "passwd"; "$" = $pgPass },
                    @{ "@key" = "dbtype"; "$" = "postgis" },
                    @{ "@key" = "Expose primary keys"; "$" = "true" }
                )
            }
        }
    } | ConvertTo-Json -Depth 5
    Invoke-RestMethod -Uri "$gsUrl/workspaces/$workspace/datastores" -Method Post -Headers $headers -ContentType "application/json" -Body $dsBody | Out-Null
    Write-Host "   PostGIS datastore gekoppeld."
}

# 3. ALLE POSTGIS TABELLEN AUTOMATISCH PUBLICEREN EN BOUNDING BOX BIJWERKEN
Write-Host "3. PostGIS tabellen ophalen en publiceren..."
$availableTables = Invoke-RestMethod -Uri "$gsUrl/workspaces/$workspace/datastores/$datastore/featuretypes.json?list=available" -Method Get -Headers $headers

if ($availableTables.list.string) {
    foreach ($table in $availableTables.list.string) {
        if ($table -in @("spatial_ref_sys", "geography_columns", "geometry_columns")) { continue }
        
        Write-Host "   Publiceren van nieuwe tabel: $table"
        # Stel direct een geldige bounding box voor Nederland (EPSG:28992) in voor lege tabellen
        $ftBody = @{
            featureType = @{
                name = $table
                srs = "EPSG:28992"
                nativeBoundingBox = @{
                    minx = 10000; maxx = 280000; miny = 300000; maxy = 625000
                    crs = @{ "@class" = "projected"; "$" = "EPSG:28992" }
                }
                latLonBoundingBox = @{
                    minx = 3.2; maxx = 7.3; miny = 50.7; maxy = 53.7
                    crs = "EPSG:4326"
                }
            }
        } | ConvertTo-Json -Depth 5
        Invoke-RestMethod -Uri "$gsUrl/workspaces/$workspace/datastores/$datastore/featuretypes" -Method Post -Headers $headers -ContentType "application/json" -Body $ftBody | Out-Null
    }
}

# Herbereken de bounding box voor alle reeds gepubliceerde lagen (handig nadat je data in QGIS hebt getekend)
Write-Host "   Bounding boxes herberekenen voor gepubliceerde lagen..."
$publishedTables = Invoke-RestMethod -Uri "$gsUrl/workspaces/$workspace/datastores/$datastore/featuretypes.json" -Method Get -Headers $headers
if ($publishedTables.featureTypes.featureType) {
    foreach ($ft in $publishedTables.featureTypes.featureType) {
        $layerName = $ft.name
        $putBody = @{ featureType = @{ name = $layerName } } | ConvertTo-Json
        Invoke-RestMethod -Uri "$gsUrl/workspaces/$workspace/datastores/$datastore/featuretypes/$layerName`?recalculate=nativebbox,latlonbbox" -Method Put -Headers $headers -ContentType "application/json" -Body $putBody | Out-Null
        Write-Host "   Bounding box bijgewerkt voor: $layerName"
    }
}


# 4. SLD STIJLEN UPLOADEN EN KOPPELEN AAN DE LAAG
Write-Host "4. SLD stijlen uploaden en koppelen..."
Get-ChildItem ./geoserver/styles/*.sld | ForEach-Object {
    $styleName = $_.BaseName
    $sldContent = Get-Content $_.FullName -Raw
    
    # Stap 4a: Stijl registreren als hij nog niet bestaat
    try {
        Invoke-RestMethod -Uri "$gsUrl/workspaces/$workspace/styles/$styleName.json" -Method Get -Headers $headers | Out-Null
    } catch {
        $styleBody = @{ style = @{ name = $styleName; filename = "$styleName.sld" } } | ConvertTo-Json
        Invoke-RestMethod -Uri "$gsUrl/workspaces/$workspace/styles" -Method Post -Headers $headers -ContentType "application/json" -Body $styleBody | Out-Null
    }

    # Stap 4b: SLD XML uploaden (PUT werkt bestaande stijl altijd bij!)
    Invoke-RestMethod -Uri "$gsUrl/workspaces/$workspace/styles/$styleName" -Method Put -Headers $headers -ContentType "application/vnd.ogc.sld+xml" -Body $sldContent | Out-Null
    Write-Host "   Stijl '$styleName' geüpload."

    # Stap 4c: Stijl als standaard koppelen aan de gelijknamige laag (bijv. wijken.sld -> laag wijken)
    try {
        $layerBody = @{ layer = @{ defaultStyle = @{ name = "$workspace`:$styleName" } } } | ConvertTo-Json -Depth 3
        Invoke-RestMethod -Uri "$gsUrl/layers/$workspace`:$styleName" -Method Put -Headers $headers -ContentType "application/json" -Body $layerBody | Out-Null
        Write-Host "   Stijl '$styleName' gekoppeld aan laag '$workspace`:$styleName'."
    } catch {
        Write-Host "   Geen bijbehorende laag gevonden voor stijl '$styleName' (overgeslagen)."
    }
}
