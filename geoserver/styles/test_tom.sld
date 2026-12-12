<?xml version="1.0" encoding="UTF-8"?>
<StyledLayerDescriptor version="1.0.0"
 xsi:schemaLocation="http://opengis.net StyledLayerDescriptor.xsd"
 xmlns="http://opengis.net"
 xmlns:ogc="http://opengis.net"
 xmlns:xlink="http://w3.org"
 xmlns:xsi="http://w3.org">
  <NamedLayer>
    <Name>test_tom</Name>
    <UserStyle>
      <Title>Test Tom Hoogteklassen</Title>
      <FeatureTypeStyle>
        
        <!-- KLASSE 1: Laag (hoogte <= 0) -> Blauw -->
        <Rule>
          <Name>Laag (&lt;= 0 m)</Name>
          <Title>Laag (&lt;= 0 m)</Title>
          <ogc:Filter>
            <ogc:PropertyIsLessThanOrEqualTo>
              <ogc:PropertyName>hoogte</ogc:PropertyName>
              <ogc:Literal>0</ogc:Literal>
            </ogc:PropertyIsLessThanOrEqualTo>
          </ogc:Filter>
          <PointSymbolizer>
            <Graphic>
              <Mark>
                <WellKnownName>circle</WellKnownName>
                <Fill><CssParameter name="fill">#2b83ba</CssParameter></Fill>
                <Stroke><CssParameter name="stroke">#ffffff</CssParameter><CssParameter name="stroke-width">1</CssParameter></Stroke>
              </Mark>
              <Size>10</Size>
            </Graphic>
          </PointSymbolizer>
          <LineSymbolizer>
            <Stroke><CssParameter name="stroke">#2b83ba</CssParameter><CssParameter name="stroke-width">3</CssParameter></Stroke>
          </LineSymbolizer>
          <PolygonSymbolizer>
            <Fill><CssParameter name="fill">#2b83ba</CssParameter><CssParameter name="fill-opacity">0.6</CssParameter></Fill>
            <Stroke><CssParameter name="stroke">#1a5276</CssParameter><CssParameter name="stroke-width">1.5</CssParameter></Stroke>
          </PolygonSymbolizer>
        </Rule>

        <!-- KLASSE 2: Midden (hoogte > 0 en <= 15) -> Groen -->
        <Rule>
          <Name>Midden (0 - 15 m)</Name>
          <Title>Midden (0 - 15 m)</Title>
          <ogc:Filter>
            <ogc:And>
              <ogc:PropertyIsGreaterThan>
                <ogc:PropertyName>hoogte</ogc:PropertyName>
                <ogc:Literal>0</ogc:Literal>
              </ogc:PropertyIsGreaterThan>
              <ogc:PropertyIsLessThanOrEqualTo>
                <ogc:PropertyName>hoogte</ogc:PropertyName>
                <ogc:Literal>15</ogc:Literal>
              </ogc:PropertyIsLessThanOrEqualTo>
            </ogc:And>
          </ogc:Filter>
          <PointSymbolizer>
            <Graphic>
              <Mark>
                <WellKnownName>circle</WellKnownName>
                <Fill><CssParameter name="fill">#66bd63</CssParameter></Fill>
                <Stroke><CssParameter name="stroke">#ffffff</CssParameter><CssParameter name="stroke-width">1</CssParameter></Stroke>
              </Mark>
              <Size>10</Size>
            </Graphic>
          </PointSymbolizer>
          <LineSymbolizer>
            <Stroke><CssParameter name="stroke">#66bd63</CssParameter><CssParameter name="stroke-width">3</CssParameter></Stroke>
          </LineSymbolizer>
          <PolygonSymbolizer>
            <Fill><CssParameter name="fill">#66bd63</CssParameter><CssParameter name="fill-opacity">0.6</CssParameter></Fill>
            <Stroke><CssParameter name="stroke">#1b7837</CssParameter><CssParameter name="stroke-width">1.5</CssParameter></Stroke>
          </PolygonSymbolizer>
        </Rule>

        <!-- KLASSE 3: Hoog (hoogte > 15) -> Rood -->
        <Rule>
          <Name>Hoog (&gt; 15 m)</Name>
          <Title>Hoog (&gt; 15 m)</Title>
          <ogc:Filter>
            <ogc:PropertyIsGreaterThan>
              <ogc:PropertyName>hoogte</ogc:PropertyName>
              <ogc:Literal>15</ogc:Literal>
            </ogc:PropertyIsGreaterThan>
          </ogc:Filter>
          <PointSymbolizer>
            <Graphic>
              <Mark>
                <WellKnownName>circle</WellKnownName>
                <Fill><CssParameter name="fill">#d7191c</CssParameter></Fill>
                <Stroke><CssParameter name="stroke">#ffffff</CssParameter><CssParameter name="stroke-width">1</CssParameter></Stroke>
              </Mark>
              <Size>10</Size>
            </Graphic>
          </PointSymbolizer>
          <LineSymbolizer>
            <Stroke><CssParameter name="stroke">#d7191c</CssParameter><CssParameter name="stroke-width">3</CssParameter></Stroke>
          </LineSymbolizer>
          <PolygonSymbolizer>
            <Fill><CssParameter name="fill">#d7191c</CssParameter><CssParameter name="fill-opacity">0.6</CssParameter></Fill>
            <Stroke><CssParameter name="stroke">#99000d</CssParameter><CssParameter name="stroke-width">1.5</CssParameter></Stroke>
          </PolygonSymbolizer>
        </Rule>

      </FeatureTypeStyle>
    </UserStyle>
  </NamedLayer>
</StyledLayerDescriptor>
