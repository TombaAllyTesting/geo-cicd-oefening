<?xml version="1.0" encoding="UTF-8"?>
<StyledLayerDescriptor version="1.0.0"
 xsi:schemaLocation="http://opengis.net StyledLayerDescriptor.xsd"
 xmlns="http://opengis.net"
 xmlns:ogc="http://opengis.net"
 xmlns:xlink="http://w3.org"
 xmlns:xsi="http://w3.org">
  <NamedLayer>
    <Name>wijken</Name>
    <UserStyle>
      <Title>Wijken Stijl (Oranje met Halo)</Title>
      <FeatureTypeStyle>
        <Rule>
          <Name>Wijkvlak</Name>
          <PolygonSymbolizer>
            <Fill>
              <CssParameter name="fill">#f16913</CssParameter>
              <CssParameter name="fill-opacity">0.45</CssParameter>
            </Fill>
            <Stroke>
              <CssParameter name="stroke">#8c2d04</CssParameter>
              <CssParameter name="stroke-width">2</CssParameter>
            </Stroke>
          </PolygonSymbolizer>
          <TextSymbolizer>
            <Label>
              <ogc:PropertyName>auto_naam</ogc:PropertyName>
            </Label>
            <Font>
              <CssParameter name="font-family">Arial</CssParameter>
              <CssParameter name="font-size">12</CssParameter>
              <CssParameter name="font-weight">bold</CssParameter>
            </Font>
            <Halo>
              <Radius>2</Radius>
              <Fill>
                <CssParameter name="fill">#ffffff</CssParameter>
              </Fill>
            </Halo>
            <Fill>
              <CssParameter name="fill">#000000</CssParameter>
            </Fill>
          </TextSymbolizer>
        </Rule>
      </FeatureTypeStyle>
    </UserStyle>
  </NamedLayer>
</StyledLayerDescriptor>
