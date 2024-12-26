<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" 
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:fo="http://www.w3.org/1999/XSL/Format">
    
    <xsl:template name="summary">
        <xsl:if test="resume/summary">
            <fo:block font-family="Times New Roman" font-size="12pt" font-weight="bold" border-bottom="1pt solid black" padding-bottom="3pt" margin-bottom="6pt">
                Summary
            </fo:block>
            <fo:block font-family="Times New Roman" font-size="10pt" margin-bottom="6pt">
                <xsl:value-of select="resume/summary" />
            </fo:block>
        </xsl:if>
    </xsl:template>
</xsl:stylesheet>