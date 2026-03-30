<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0"
xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template match="/">

<html>
<head>
    <title>Medical Store</title>
    <style>
        body {
            text-align: center;
            font-family: Arial;
        }

        table {
            border-collapse: collapse;
            margin: auto; /* centers table */
            width: 60%;
        }

        th, td {
            border: 1px solid black;
            padding: 10px;
            text-align: center;
        }

        th {
            background-color: lightgreen;
        }

        th:hover{
            background-color: lightblue;
        }

        td:hover{
            background-color: lightyellow;
        }

        h2 {
            margin-bottom: 20px;
            margin-top: 20px;
        }
    </style>
</head>

<body>
    <h2>Medical Store Medicines</h2>

    <table>
        <tr>
            <th>Medicine Name</th>
            <th>Company</th>
            <th>Price (₹)</th>
        </tr>

        <xsl:for-each select="medicalstore/medicine">
            <tr>
                <td><xsl:value-of select="name"/></td>
                <td><xsl:value-of select="company"/></td>
                <td><xsl:value-of select="price"/></td>
            </tr>
        </xsl:for-each>

    </table>

</body>
</html>

</xsl:template>
</xsl:stylesheet>