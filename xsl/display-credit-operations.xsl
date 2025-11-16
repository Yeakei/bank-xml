<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <!-- Template principal de la transformation -->
    <xsl:template match="/">
        <html>
            <head>
                <title>Opérations Crédit - Relevé Bancaire</title>
            </head>
            <body>
                <h1>Opérations de type "CREDIT"</h1>
                <table border="1">
                    <tr>
                        <th>Date</th>
                        <th>Montant</th>
                        <th>Description</th>
                    </tr>
                    <!-- Sélectionner toutes les opérations de type "CREDIT" -->
                    <xsl:for-each select="/releve/operations/operation[@type='CREDIT']">
                        <tr>
                            <!-- Afficher la date de l'opération -->
                            <td>
                                <xsl:value-of select="@date"/>
                            </td>
                            <!-- Afficher le montant de l'opération -->
                            <td>
                                <xsl:value-of select="@montant"/>
                            </td>
                            <!-- Afficher la description de l'opération -->
                            <td>
                                <xsl:value-of select="@description"/>
                            </td>
                        </tr>
                    </xsl:for-each>
                </table>
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>