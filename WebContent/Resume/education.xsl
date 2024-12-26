<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" 
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:fo="http://www.w3.org/1999/XSL/Format">
    
    <xsl:template name="education">
        <xsl:if test="resume/education">
            <fo:block font-family="Times New Roman" font-size="12pt" font-weight="bold" border-bottom="1pt solid black" padding-bottom="3pt" margin-bottom="6pt">
                Education
            </fo:block>
            <xsl:for-each select="resume/education/school">
                <fo:block font-size="10pt" margin-bottom="6pt">
                    <xsl:if test="university">
                        <fo:inline-container width="70%">
                            <fo:block font-family="Times New Roman" font-weight="bold">
                                <xsl:value-of select="university"/>
                            </fo:block>
                        </fo:inline-container>
                    </xsl:if>
                    
                    <xsl:if test="location">
                        <fo:inline-container width="30%" text-align="right">
                            <fo:block font-family="Times New Roman" font-style="italic">
                                <xsl:value-of select="location"/>
                            </fo:block>
                        </fo:inline-container>
                    </xsl:if>
                    
                    <fo:block font-family="Times New Roman">
                        <xsl:if test="degree">
                            <fo:inline-container width="70%">
                                <fo:block font-style="italic">
                                    <xsl:value-of select="degree"/>
                                </fo:block>
                            </fo:inline-container>
                        </xsl:if>
                        
                        <xsl:if test="graduation-period">
                            <fo:inline-container width="30%" text-align="right">
                                <fo:block font-family="Times New Roman" font-style="italic">
                                    <xsl:if test="graduation-period/start-date">
                                        <xsl:value-of select="graduation-period/start-date"/> - 
                                    </xsl:if>
                                    <xsl:value-of select="graduation-period/end-date"/>
                                </fo:block>
                            </fo:inline-container>
                        </xsl:if>
                    </fo:block>
                </fo:block>
            </xsl:for-each>
        </xsl:if>
    </xsl:template>
</xsl:stylesheet>