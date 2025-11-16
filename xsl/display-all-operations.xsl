<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <!-- Calcul des totaux des opérations de crédit et de débit -->
    <xsl:variable name="totalDebit" select="sum(//operation[@type='DEBIT']/@montant)"/>
    <xsl:variable name="totalCredit" select="sum(//operation[@type='CREDIT']/@montant)"/>
    <xsl:template match="/">
        <html>
            <head>
                <title>Relevé Bancaire</title>
            </head>
            <body>
                <h1>Relevé bancaire</h1>
                <p>RIB:
                    <xsl:value-of select="/releve/@RIB"/>
                </p>
                <p>Date du relevé:
                    <xsl:value-of select="/releve/dateReleve"/>
                </p>
                <p>Solde:
                    <xsl:value-of select="/releve/solde"/>
                </p>
                <h2>Opérations</h2>
                <table border="1">
                    <tr>
                        <th>Type</th>
                        <th>Date</th>
                        <th>Montant</th>
                        <th>Description</th>
                    </tr>
                    <xsl:for-each select="/releve/operations/operation">
                        <tr>
                            <td>
                                <xsl:value-of select="@type"/>
                            </td>
                            <td>
                                <xsl:value-of select="@date"/>
                            </td>
                            <td>
                                <xsl:value-of select="@montant"/>
                            </td>
                            <td>
                                <xsl:value-of select="@description"/>
                            </td>
                        </tr>
                    </xsl:for-each>
                </table>
                <h3>Totaux</h3>
                <p>Total des crédits:
                    <xsl:value-of select="$totalCredit"/>
                </p>
                <p>Total des débits:
                    <xsl:value-of select="$totalDebit"/>
                </p>
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>