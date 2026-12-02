<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
                version="3.0">

    <xsl:output method="text" encoding="UTF-8"/>

    <xsl:template match="/">
        <xsl:text>@prefix rdf: &lt;http://www.w3.org/1999/02/22-rdf-syntax-ns#&gt; .
@prefix rdfs: &lt;http://www.w3.org/2000/01/rdf-schema#&gt; .
@prefix xsd: &lt;http://www.w3.org/2001/XMLSchema#&gt; .
@prefix schema: &lt;http://schema.org/&gt; .
@prefix ex: &lt;http://example.org/vocabulary/&gt; .

</xsl:text>
        <xsl:apply-templates select="carModels/carModel"/>
    </xsl:template>

    <!-- ======================= car model ======================== -->

    <xsl:template match="carModel">
        <xsl:text>&lt;</xsl:text><xsl:value-of select="@iri"/><xsl:text>&gt; a ex:CarModel ;
    schema:name </xsl:text><xsl:apply-templates select="modelName" mode="literal"/><xsl:text> ;
    schema:releaseDate </xsl:text><xsl:apply-templates select="debutDate" mode="literal"/><xsl:text> ;
    ex:enginePower </xsl:text><xsl:apply-templates select="enginePower" mode="literal"/><xsl:text> .

</xsl:text>
        <xsl:apply-templates select="car"/>
    </xsl:template>

    <!-- ============== car (its model is the parent car model) =========== -->

    <xsl:template match="car">
        <xsl:text>&lt;</xsl:text><xsl:value-of select="@iri"/><xsl:text>&gt; a schema:Car ;
</xsl:text>
        <xsl:apply-templates select="dealer | buyer"/>
        <xsl:text>    rdfs:label </xsl:text><xsl:apply-templates select="." mode="label"/><xsl:text> ;
    schema:color </xsl:text><xsl:apply-templates select="color" mode="literal"/><xsl:text> ;
    schema:productionDate </xsl:text><xsl:apply-templates select="manufacturedDate" mode="literal"/><xsl:text> ;
    schema:vehicleIdentificationNumber "</xsl:text><xsl:value-of select="vin"/><xsl:text>" ;
    schema:model &lt;</xsl:text><xsl:value-of select="../@iri"/><xsl:text>&gt; .

</xsl:text>
    </xsl:template>

    <!-- in stock at a dealership stored in hierarchy 1 -->
    <xsl:template match="dealer">
        <xsl:text>    ex:dealer &lt;</xsl:text><xsl:value-of select="@iri"/><xsl:text>&gt; ;
</xsl:text>
    </xsl:template>

    <!-- sold to a customer stored in hierarchy 2 -->
    <xsl:template match="buyer">
        <xsl:text>    ex:buyer &lt;</xsl:text><xsl:value-of select="@iri"/><xsl:text>&gt; ;
</xsl:text>
    </xsl:template>

    <!-- car label "Color Model"  -->
    <xsl:template match="car" mode="label">
        <xsl:variable name="label"
                      select="concat(upper-case(substring(color, 1, 1)), substring(color, 2), ' ', ../modelName)"/>
        <xsl:text>"</xsl:text>
        <xsl:value-of select="replace(replace($label, '\\', '\\\\'), '&quot;', '\\&quot;')"/>
        <xsl:text>"@</xsl:text>
        <xsl:value-of select="color/@xml:lang"/>
    </xsl:template>

    <!-- =================== literals ======================== -->

    <!-- text with a language tag -->
    <xsl:template match="*[@xml:lang]" mode="literal">
        <xsl:text>"</xsl:text>
        <xsl:value-of select="replace(replace(., '\\', '\\\\'), '&quot;', '\\&quot;')"/>
        <xsl:text>"@</xsl:text>
        <xsl:value-of select="@xml:lang"/>
    </xsl:template>

    <xsl:template match="debutDate | manufacturedDate" mode="literal">
        <xsl:text>"</xsl:text><xsl:value-of select="."/><xsl:text>"^^xsd:date</xsl:text>
    </xsl:template>

    <xsl:template match="enginePower" mode="literal">
        <xsl:text>"</xsl:text><xsl:value-of select="."/><xsl:text>"^^xsd:integer</xsl:text>
    </xsl:template>

    <xsl:template match="text()"/>

</xsl:stylesheet>
