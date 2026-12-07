<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet
    version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output
        method="html"
        encoding="UTF-8"
        indent="yes"/>

    <xsl:template match="/">

        <html lang="fr">

            <head>

                <meta charset="UTF-8"/>

                <meta name="viewport"
                      content="width=device-width, initial-scale=1.0"/>

                <title>Rapport des mandats</title>

                <style>

                    * {
                        box-sizing: border-box;
                    }

                    body {
                        font-family: Arial, Helvetica, sans-serif;
                        background-color: #f2f5f8;
                        color: #253548;
                        margin: 0;
                        padding: 35px 20px;
                    }

                    .container {
                        max-width: 1250px;
                        margin: 0 auto;
                        background-color: #ffffff;
                        padding: 32px;
                        border-radius: 12px;
                        box-shadow: 0 4px 18px rgba(0, 0, 0, 0.08);
                    }

                    h1 {
                        text-align: center;
                        color: #173653;
                        font-size: 29px;
                        margin: 0 0 10px;
                    }

                    .subtitle {
                        text-align: center;
                        color: #718096;
                        font-size: 15px;
                        margin: 0 0 30px;
                    }

                    .table-wrapper {
                        width: 100%;
                        overflow-x: auto;
                    }

                    table {
                        width: 100%;
                        min-width: 1000px;
                        border-collapse: collapse;
                        background-color: #ffffff;
                    }

                    th {
                        background-color: #173653;
                        color: #ffffff;
                        padding: 16px 12px;
                        text-align: center;
                        border: 1px solid #173653;
                        font-size: 14px;
                    }

                    td {
                        padding: 14px 12px;
                        border: 1px solid #d8e0e8;
                        vertical-align: middle;
                        font-size: 13px;
                    }

                    tbody tr:nth-child(even) {
                        background-color: #f7f9fc;
                    }

                    tbody tr:hover {
                        background-color: #edf4fa;
                    }

                    .number {
                        text-align: center;
                        font-weight: bold;
                        color: #173653;
                        white-space: nowrap;
                    }

                    .date {
                        text-align: center;
                        white-space: nowrap;
                    }

                    .details {
                        margin: 0;
                        padding-left: 20px;
                        line-height: 1.8;
                    }

                    .details li {
                        padding: 1px 0;
                    }

                    .field-label {
                        font-weight: bold;
                        color: #173653;
                    }

                    .status {
                        display: inline-block;
                        padding: 7px 12px;
                        border-radius: 20px;
                        font-size: 12px;
                        font-weight: bold;
                        white-space: nowrap;
                    }

                    .received {
                        background-color: #e5f4eb;
                        color: #247344;
                    }

                    .pending {
                        background-color: #fff1dc;
                        color: #98600b;
                    }

                    .amount {
                        text-align: right;
                        white-space: nowrap;
                        font-weight: bold;
                        color: #173653;
                    }

                    tfoot td {
                        background-color: #eaf0f6;
                        font-weight: bold;
                        padding: 15px 12px;
                    }

                    .total-label {
                        text-align: right;
                        color: #173653;
                    }

                    .grand-total td {
                        background-color: #dce8f2;
                        color: #173653;
                    }

                    .footer {
                        text-align: center;
                        margin-top: 27px;
                        color: #8a96a3;
                        font-size: 12px;
                    }

                    @media screen and (max-width: 800px) {

                        body {
                            padding: 15px;
                        }

                        .container {
                            padding: 18px;
                        }

                        h1 {
                            font-size: 23px;
                        }

                    }

                </style>

            </head>

            <body>

                <div class="container">

                    <h1>Rapport des mandats</h1>

                    <p class="subtitle">
                        Tableau récapitulatif des mandats et de leurs montants
                    </p>

                    <div class="table-wrapper">

                        <table>

                            <thead>

                                <tr>
                                    <th>Num</th>
                                    <th>Date</th>
                                    <th>Expéditeur</th>
                                    <th>Destinataire</th>
                                    <th>État</th>
                                    <th>Montant</th>
                                </tr>

                            </thead>

                            <tbody>

                                <xsl:for-each select="/rapport/mandat">

                                    <tr>

                                        <td class="number">
                                            <xsl:value-of select="@num"/>
                                        </td>

                                        <td class="date">
                                            <xsl:value-of select="@date"/>
                                        </td>

                                        <!-- Informations de l'expediteur -->
                                        <td>

                                            <ul class="details">

                                                <li>
                                                    <span class="field-label">CIN :</span>
                                                    <xsl:text> </xsl:text>
                                                    <xsl:value-of select="expediteur/@cin"/>
                                                </li>

                                                <li>
                                                    <span class="field-label">Nom :</span>
                                                    <xsl:text> </xsl:text>
                                                    <xsl:value-of select="expediteur/@nom"/>
                                                </li>

                                                <li>
                                                    <span class="field-label">Prénom :</span>
                                                    <xsl:text> </xsl:text>
                                                    <xsl:value-of select="expediteur/@prenom"/>
                                                </li>

                                                <li>
                                                    <span class="field-label">Ville :</span>
                                                    <xsl:text> </xsl:text>
                                                    <xsl:value-of select="expediteur/@ville"/>
                                                </li>

                                            </ul>

                                        </td>

                                        <!-- Informations du destinataire -->
                                        <td>

                                            <ul class="details">

                                                <li>
                                                    <span class="field-label">CIN :</span>
                                                    <xsl:text> </xsl:text>
                                                    <xsl:value-of select="destinataire/@cin"/>
                                                </li>

                                                <li>
                                                    <span class="field-label">Nom :</span>
                                                    <xsl:text> </xsl:text>
                                                    <xsl:value-of select="destinataire/@nom"/>
                                                </li>

                                                <li>
                                                    <span class="field-label">Prénom :</span>
                                                    <xsl:text> </xsl:text>
                                                    <xsl:value-of select="destinataire/@prenom"/>
                                                </li>

                                                <li>
                                                    <span class="field-label">Ville :</span>
                                                    <xsl:text> </xsl:text>
                                                    <xsl:value-of select="destinataire/@ville"/>
                                                </li>

                                            </ul>

                                        </td>

                                        <!-- Etat du mandat -->
                                        <td>

                                            <xsl:choose>

                                                <xsl:when test="@etat='reçu'">

                                                    <span class="status received">
                                                        Reçu
                                                    </span>

                                                </xsl:when>

                                                <xsl:otherwise>

                                                    <span class="status pending">
                                                        Non reçu
                                                    </span>

                                                </xsl:otherwise>

                                            </xsl:choose>

                                        </td>

                                        <!-- Montant du mandat -->
                                        <td class="amount">

                                            <xsl:value-of
                                                select="format-number(number(@montant), '0.00')"/>

                                        </td>

                                    </tr>

                                </xsl:for-each>

                            </tbody>

                            <!-- Lignes de calcul des totaux -->
                            <tfoot>

                                <tr class="grand-total">

                                    <td colspan="5" class="total-label">
                                        Total des mandats
                                    </td>

                                    <td class="amount">

                                        <xsl:value-of
                                            select="format-number(sum(/rapport/mandat/@montant), '0.00')"/>

                                    </td>

                                </tr>

                                <tr>

                                    <td colspan="5" class="total-label">
                                        Total des mandats reçus
                                    </td>

                                    <td class="amount">

                                        <xsl:value-of
                                            select="format-number(sum(/rapport/mandat[@etat='reçu']/@montant), '0.00')"/>

                                    </td>

                                </tr>

                                <tr>

                                    <td colspan="5" class="total-label">
                                        Total des mandats non reçus
                                    </td>

                                    <td class="amount">

                                        <xsl:value-of
                                            select="format-number(sum(/rapport/mandat[@etat='non_reçu']/@montant), '0.00')"/>

                                    </td>

                                </tr>

                            </tfoot>

                        </table>

                    </div>

                    <div class="footer">
                        TP XML - DTD - XSD - XSLT
                    </div>

                </div>

            </body>

        </html>

    </xsl:template>

</xsl:stylesheet>
