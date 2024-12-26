<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" 
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:fo="http://www.w3.org/1999/XSL/Format">
    
    <xsl:template name="skills">
        <xsl:if test="resume/skills">
            <fo:block font-family="Times New Roman" font-size="12pt" font-weight="bold" border-bottom="1pt solid black" padding-bottom="3pt" margin-bottom="6pt">
                Technical Skills
            </fo:block>
            <fo:table table-layout="fixed" width="100%" font-family="Times New Roman" font-size="10pt" margin-bottom="6pt">
                <fo:table-column column-width="30%"/>
                <fo:table-column column-width="70%"/>
                <fo:table-body>
                    <xsl:for-each select="resume/skills/skill-category">
                        <xsl:if test="skill">
                            <fo:table-row>
                                <fo:table-cell padding-right="10pt">
                                    <xsl:if test="@name">
                                        <fo:block font-weight="bold">
                                            <xsl:value-of select="@name"/>
                                        </fo:block>
                                    </xsl:if>
                                </fo:table-cell>
                                <fo:table-cell>
                                    <fo:block>
                                        <xsl:for-each select="skill">
                                            <xsl:value-of select="."/>
                                            <xsl:if test="position() != last()">, </xsl:if>
                                        </xsl:for-each>
                                    </fo:block>
                                </fo:table-cell>
                            </fo:table-row>
                        </xsl:if>
                    </xsl:for-each>
                </fo:table-body>
            </fo:table>
        </xsl:if>
    </xsl:template>
</xsl:stylesheet>