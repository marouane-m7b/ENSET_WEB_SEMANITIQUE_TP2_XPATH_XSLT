<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" encoding="UTF-8" indent="yes"/>
  <xsl:template match="/">
    <html>
      <head>
        <title>Bibliotheque</title>
        <style>
          body { font-family: Arial, sans-serif; text-align: center; }
          h1   { font-size: 2.5em; font-weight: bold; }
          p    { margin: 4px 0; }
          .titre   { font-style: italic; }
          .ref     { color: #8B4513; }
        </style>
      </head>
      <body>
        <h1>Bibliotheque</h1>

        <xsl:for-each select="bibliotheque/livre">
          <p>
            <span class="titre"><xsl:value-of select="titre"/></span>
            <xsl:text> </xsl:text>
            <xsl:value-of select="auteur"/>
            <xsl:text> </xsl:text>
            <span class="ref"><xsl:value-of select="ref"/></span>
          </p>
        </xsl:for-each>

      </body>
    </html>
  </xsl:template>

</xsl:stylesheet>
