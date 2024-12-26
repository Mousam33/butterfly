<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
xmlns:fo="http://www.w3.org/1999/XSL/Format">

<xsl:template name="personal-info">
    <xsl:if test="resume/personal-info">
        <xsl:if test="resume/personal-info/full-name">
            <fo:block font-family="Times New Roman" text-align="center" font-size="16pt" font-weight="bold" margin-bottom="10pt">
                <xsl:value-of select="resume/personal-info/full-name"/>
            </fo:block>
        </xsl:if>
        <xsl:if test="resume/personal-info/contact">
            <fo:block font-family="Times New Roman" text-align="center" font-size="10pt" margin-bottom="15pt">
                <xsl:apply-templates select="resume/personal-info/contact/*" mode="contact"/>
            </fo:block>
        </xsl:if>
    </xsl:if>
</xsl:template>

<xsl:template match="*" mode="contact">
    <xsl:if test="position() > 1"> | </xsl:if>
    <xsl:choose>
        <xsl:when test="name() = 'phone'">
            <xsl:value-of select="."/>
        </xsl:when>
        <xsl:when test="name() = 'email'">
            <fo:basic-link external-destination="mailto:{.}" color="blue" text-decoration="underline">
                <xsl:value-of select="."/>
            </fo:basic-link>
        </xsl:when>
        <xsl:when test="name() = 'linkedin'">
            <fo:basic-link external-destination="https://{.}" color="blue" text-decoration="underline">
                LinkedIn
            </fo:basic-link>
        </xsl:when>
        <xsl:when test="name() = 'github'">
            <fo:basic-link external-destination="https://{.}" color="blue" text-decoration="underline">
                GitHub
            </fo:basic-link>
        </xsl:when>
    </xsl:choose>
</xsl:template>

</xsl:stylesheet>