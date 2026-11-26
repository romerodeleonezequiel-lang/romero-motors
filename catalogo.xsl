<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" encoding="UTF-8" indent="yes"/>

  <!-- Transforma datos.xml en el catálogo visible de catalog.html.
       También funciona al abrir datos.xml directamente en el navegador. -->
  <xsl:template match="/">
    <html lang="es">
      <head>
        <meta charset="UTF-8"/>
        <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
        <title>Catálogo | Romero Motors</title>
        <link rel="stylesheet" href="css/styles.css"/>
      </head>
      <body>
        <div class="catalogo-grid">
          <xsl:for-each select="catalogo/auto">
            <article class="auto-card">
              <img>
                <xsl:attribute name="src"><xsl:value-of select="imagen"/></xsl:attribute>
                <xsl:attribute name="alt"><xsl:value-of select="marca"/><xsl:text> </xsl:text><xsl:value-of select="modelo"/><xsl:text> </xsl:text><xsl:value-of select="anio"/></xsl:attribute>
              </img>
              <div class="auto-cuerpo">
                <span>
                  <xsl:attribute name="class">
                    <xsl:text>etiqueta</xsl:text>
                    <xsl:if test="estado = 'Usado'"><xsl:text> usado</xsl:text></xsl:if>
                  </xsl:attribute>
                  <xsl:value-of select="estado"/>
                </span>
                <h3><xsl:value-of select="marca"/><xsl:text> </xsl:text><xsl:value-of select="modelo"/></h3>
                <p><strong>Año:</strong><xsl:text> </xsl:text><xsl:value-of select="anio"/><xsl:text> · </xsl:text><xsl:value-of select="tipo"/></p>
                <p><strong>Motor:</strong><xsl:text> </xsl:text><xsl:value-of select="motor"/><xsl:text> · </xsl:text><xsl:value-of select="transmision"/></p>
                <xsl:if test="estado = 'Usado'">
                  <p><strong>Kilometraje:</strong><xsl:text> </xsl:text><xsl:value-of select="format-number(kilometraje, '#,##0')"/><xsl:text> km</xsl:text></p>
                </xsl:if>
                <p><xsl:value-of select="descripcion"/></p>
                <p class="precio">USD $<xsl:value-of select="format-number(precio, '#,##0')"/></p>
              </div>
            </article>
          </xsl:for-each>
        </div>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
