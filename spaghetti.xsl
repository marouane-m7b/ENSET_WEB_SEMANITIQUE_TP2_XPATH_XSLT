<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:output method="html" encoding="UTF-8" indent="yes"
              doctype-public="-//W3C//DTD XHTML 1.0 Strict//EN"
              doctype-system="http://www.w3.org/TR/xhtml1/DTD/xhtml1-strict.dtd"/>

  <xsl:template match="/">
    <html xmlns="http://www.w3.org/1999/xhtml" lang="fr">
      <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8"/>
        <title>
          <xsl:value-of select="recette/fiche_technique/titre"/>
        </title>
        <style type="text/css">
          body {
            font-family: Georgia, serif;
            max-width: 700px;
            margin: 40px auto;
            background: #fffdf7;
            color: #333;
          }
          h1 {
            text-align: center;
            color: #c0392b;
            font-size: 2em;
            border-bottom: 2px solid #c0392b;
            padding-bottom: 10px;
          }
          h2 {
            color: #e67e22;
            font-size: 1.3em;
            margin-top: 30px;
          }
          .meta {
            text-align: center;
            font-style: italic;
            color: #777;
            margin-bottom: 20px;
          }
          table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
          }
          th {
            background-color: #c0392b;
            color: white;
            padding: 8px 12px;
            text-align: left;
          }
          td {
            padding: 7px 12px;
            border-bottom: 1px solid #ddd;
          }
          tr:nth-child(even) td {
            background-color: #fdf0ed;
          }
          .quantite {
            font-weight: bold;
            color: #c0392b;
            width: 120px;
          }
        </style>
      </head>
      <body>
        <h1><xsl:value-of select="recette/fiche_technique/titre"/></h1>

        <p class="meta">
          Pour <xsl:value-of select="recette/fiche_technique/portions"/> personnes —
          Durée : <xsl:value-of select="recette/fiche_technique/duree"/> —
          Difficulté : <xsl:value-of select="recette/@difficulte"/>
        </p>

        <h2>🍝 Ingrédients</h2>
        <table>
          <thead>
            <tr>
              <th>Quantité</th>
              <th>Ingrédient</th>
            </tr>
          </thead>
          <tbody>
            <xsl:for-each select="recette/ingredients/ingredient">
              <tr>
                <td class="quantite">
                  <xsl:value-of select="@quantite"/>
                </td>
                <td>
                  <xsl:value-of select="."/>
                </td>
              </tr>
            </xsl:for-each>
          </tbody>
        </table>
        <p class="meta" style="margin-top:30px;">
          Recette par <xsl:value-of select="recette/fiche_technique/auteur"/>
        </p>
      </body>
    </html>
  </xsl:template>

</xsl:stylesheet>
