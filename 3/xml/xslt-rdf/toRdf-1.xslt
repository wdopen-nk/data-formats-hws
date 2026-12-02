<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
                version="3.0">

    <xsl:output method="text" encoding="UTF-8"/>

    <xsl:template match="/">
        <xsl:text>@prefix rdf: &lt;http://www.w3.org/1999/02/22-rdf-syntax-ns#&gt; .
@prefix rdfs: &lt;http://www.w3.org/2000/01/rdf-schema#&gt; .
@prefix xsd: &lt;http://www.w3.org/2001/XMLSchema#&gt; .
@prefix schema: &lt;http://schema.org/&gt; .
@prefix vcard: &lt;http://www.w3.org/2006/vcard/ns#&gt; .
@prefix ex: &lt;http://example.org/vocabulary/&gt; .

</xsl:text>
        <xsl:apply-templates select="dealerships/dealership"/>
    </xsl:template>

    <!-- ================== dealership ===================== -->

    <xsl:template match="dealership">
        <xsl:text>&lt;</xsl:text><xsl:value-of select="@iri"/><xsl:text>&gt; a schema:AutoDealer ;
    schema:name </xsl:text><xsl:apply-templates select="name" mode="literal"/><xsl:text> ;
    schema:address </xsl:text><xsl:apply-templates select="address" mode="literal"/><xsl:text> ;
    schema:foundingDate </xsl:text><xsl:apply-templates select="foundedDate" mode="literal"/><xsl:text> .

</xsl:text>
        <xsl:apply-templates select="employee"/>
    </xsl:template>

    <!-- =========================== employee  ============================ -->

    <xsl:template match="employee">
        <xsl:text>&lt;</xsl:text><xsl:value-of select="@iri"/><xsl:text>&gt; a ex:Employee, schema:Person ;
    rdfs:label </xsl:text><xsl:apply-templates select="." mode="label"/><xsl:text> ;
    schema:givenName </xsl:text><xsl:apply-templates select="firstName" mode="literal"/><xsl:text> ;
    schema:familyName </xsl:text><xsl:apply-templates select="lastName" mode="literal"/><xsl:text> ;
</xsl:text>
        <xsl:apply-templates select="phoneNumber"/>
        <xsl:text>    schema:worksFor &lt;</xsl:text><xsl:value-of select="../@iri"/><xsl:text>&gt; .

</xsl:text>
    </xsl:template>

    <!-- phone number as a tel: IRI -->
    <xsl:template match="phoneNumber">
        <xsl:text>    vcard:hasTelephone &lt;tel:</xsl:text><xsl:value-of select="."/><xsl:text>&gt; ;
</xsl:text>
    </xsl:template>

    <!-- person label "First Last" in the language -->
    <xsl:template match="employee" mode="label">
        <xsl:text>"</xsl:text>
        <xsl:value-of select="replace(replace(concat(firstName, ' ', lastName), '\\', '\\\\'), '&quot;', '\\&quot;')"/>
        <xsl:text>"@</xsl:text>
        <xsl:value-of select="firstName/@xml:lang"/>
    </xsl:template>

    <!-- ==================== literals ===================== -->

    <!-- text with a language tag -->
    <xsl:template match="*[@xml:lang]" mode="literal">
        <xsl:text>"</xsl:text>
        <xsl:value-of select="replace(replace(., '\\', '\\\\'), '&quot;', '\\&quot;')"/>
        <xsl:text>"@</xsl:text>
        <xsl:value-of select="@xml:lang"/>
    </xsl:template>

    <xsl:template match="foundedDate" mode="literal">
        <xsl:text>"</xsl:text><xsl:value-of select="."/><xsl:text>"^^xsd:date</xsl:text>
    </xsl:template>

    <xsl:template match="text()"/>

</xsl:stylesheet>
