<?xml version="1.0" encoding="UTF-8"?>
<!--
car models are listed from the newest to the oldest 
each model shows its details and a table of its cars, sorted by production date
each car shows whether it is in stock (and where) or sold (and to whom)

-->
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
                xmlns:xs="http://www.w3.org/2001/XMLSchema"
                exclude-result-prefixes="xs"
                version="2.0">

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    
    <xsl:variable name="dealerships" select="doc(resolve-uri('data-1.xml', base-uri(/)))"/>
    <xsl:variable name="customers" select="doc(resolve-uri('data-2.xml', base-uri(/)))"/>

    <xsl:key name="dealershipByIri" match="dealership" use="@iri"/>
    <xsl:key name="customerByIri" match="customer" use="@iri"/>

    <!-- ================ page ==================== -->
    <xsl:template match="/">
        <html lang="en">
            <head>
                <meta http-equiv="Content-Type" content="text/html; charset=UTF-8"/>
                <title>Car models and cars</title>
                <style>
                    body { font-family: sans-serif; max-width: 60em; margin: 2em auto; }
                    table { border-collapse: collapse; width: 100%; }
                    th, td { border: 1px solid #999; padding: 0.3em 0.6em; text-align: left; }
                    th { background: #eee; }
                    .in-stock { background: #e6f4e6; }
                    .sold { background: #f4e6e6; }
                </style>
            </head>
            <body>
                <h1>Car models and cars</h1>
                <xsl:apply-templates select="carModels"/>
            </body>
        </html>
    </xsl:template>

    <xsl:template match="carModels">
        <p>
            <xsl:value-of select="count(carModel)"/> car models,
            <xsl:value-of select="count(carModel/car)"/> cars:
            <xsl:value-of select="count(carModel/car[dealer])"/> in stock,
            <xsl:value-of select="count(carModel/car[buyer])"/> sold.
        </p>
        <!-- newest model first -->
        <xsl:apply-templates select="carModel">
            <xsl:sort select="xs:date(debutDate)" order="descending"/>
        </xsl:apply-templates>
    </xsl:template>

    <!-- ================ car model ====================== -->

    <xsl:template match="carModel">
        <section>
            <h2>
                <xsl:apply-templates select="modelName"/>
            </h2>
            <dl>
                <dt>Debut</dt>
                <dd><xsl:apply-templates select="debutDate"/></dd>
                <dt>Engine power</dt>
                <dd><xsl:value-of select="enginePower"/> kW</dd>
                <dt>Identifier</dt>
                <dd><a href="{@iri}"><xsl:value-of select="@iri"/></a></dd>
            </dl>
            <xsl:choose>
                <xsl:when test="car">
                    <table>
                        <tr>
                            <th>VIN</th>
                            <th>Color</th>
                            <th>Manufactured</th>
                            <th>Status</th>
                        </tr>
                        <!-- oldest car first -->
                        <xsl:apply-templates select="car">
                            <xsl:sort select="xs:date(manufacturedDate)"/>
                        </xsl:apply-templates>
                    </table>
                </xsl:when>
                <xsl:otherwise>
                    <p><em>No cars of this model.</em></p>
                </xsl:otherwise>
            </xsl:choose>
        </section>
    </xsl:template>

    <!-- ================= car ======================== -->

    <xsl:template match="car">
        <tr>
            <xsl:attribute name="class">
                <xsl:choose>
                    <xsl:when test="dealer">in-stock</xsl:when>
                    <xsl:when test="buyer">sold</xsl:when>
                </xsl:choose>
            </xsl:attribute>
            <td><xsl:value-of select="vin"/></td>
            <td><xsl:apply-templates select="color"/></td>
            <td><xsl:apply-templates select="manufacturedDate"/></td>
            <td><xsl:apply-templates select="dealer | buyer"/></td>
        </tr>
    </xsl:template>

    <xsl:template match="dealer">
        In stock at
        <xsl:apply-templates select="key('dealershipByIri', @iri, $dealerships)/name"/>
    </xsl:template>

    <xsl:template match="buyer">
        <xsl:variable name="customer" select="key('customerByIri', @iri, $customers)"/>
        Sold to
        <xsl:apply-templates select="$customer/firstName"/>
        <xsl:text> </xsl:text>
        <xsl:apply-templates select="$customer/lastName"/>
    </xsl:template>

    <!-- ==================== values =============== -->

    <!-- text in a natural language -->
    <xsl:template match="*[@xml:lang]">
        <span lang="{@xml:lang}"><xsl:value-of select="."/></span>
    </xsl:template>

    <!-- dates as machine-readable <time> with a human label -->
    <xsl:template match="debutDate | manufacturedDate">
        <time datetime="{.}">
            <xsl:value-of select="format-date(xs:date(.), '[D]. [M]. [Y]')"/>
        </time>
    </xsl:template>

    <xsl:template match="text()"/>

</xsl:stylesheet>
