<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
                version="3.0">

    <xsl:output method="text" encoding="UTF-8"/>

    <xsl:template match="/">
        <xsl:text>@prefix rdf: &lt;http://www.w3.org/1999/02/22-rdf-syntax-ns#&gt; .
@prefix rdfs: &lt;http://www.w3.org/2000/01/rdf-schema#&gt; .
@prefix schema: &lt;http://schema.org/&gt; .
@prefix vcard: &lt;http://www.w3.org/2006/vcard/ns#&gt; .
@prefix ex: &lt;http://example.org/vocabulary/&gt; .

</xsl:text>
        <xsl:apply-templates select="customers/customer"/>
    </xsl:template>

    <!-- ====================== customer ====================== -->

    <xsl:template match="customer">
        <xsl:text>&lt;</xsl:text><xsl:value-of select="@iri"/><xsl:text>&gt; a ex:Customer, schema:Person ;
</xsl:text>
        <xsl:apply-templates select="phoneNumber | regularCustomerOf"/>
        <xsl:text>    rdfs:label </xsl:text><xsl:apply-templates select="." mode="label"/><xsl:text> ;
    schema:givenName </xsl:text><xsl:apply-templates select="firstName" mode="literal"/><xsl:text> ;
    schema:familyName </xsl:text><xsl:apply-templates select="lastName" mode="literal"/><xsl:text> .

</xsl:text>
    </xsl:template>

    <!-- phone number as a tel: IRI -->
    <xsl:template match="phoneNumber">
        <xsl:text>    vcard:hasTelephone &lt;tel:</xsl:text><xsl:value-of select="."/><xsl:text>&gt; ;
</xsl:text>
    </xsl:template>

    <!-- regular customer of a dealership stored in hierarchy 1 -->
    <xsl:template match="regularCustomerOf">
        <xsl:text>    ex:regularCustomerOf &lt;</xsl:text><xsl:value-of select="@iri"/><xsl:text>&gt; ;
</xsl:text>
    </xsl:template>

    <!-- person label "First Last" in the language -->
    <xsl:template match="customer" mode="label">
        <xsl:text>"</xsl:text>
        <xsl:value-of select="replace(replace(concat(firstName, ' ', lastName), '\\', '\\\\'), '&quot;', '\\&quot;')"/>
        <xsl:text>"@</xsl:text>
        <xsl:value-of select="firstName/@xml:lang"/>
    </xsl:template>

    <!-- ================== literals ========================== -->

    <!-- text with a language tag -->
    <xsl:template match="*[@xml:lang]" mode="literal">
        <xsl:text>"</xsl:text>
        <xsl:value-of select="replace(replace(., '\\', '\\\\'), '&quot;', '\\&quot;')"/>
        <xsl:text>"@</xsl:text>
        <xsl:value-of select="@xml:lang"/>
    </xsl:template>

    <xsl:template match="text()"/>

</xsl:stylesheet>
