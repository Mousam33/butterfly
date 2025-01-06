<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:fo="http://www.w3.org/1999/XSL/Format">

    <xsl:template name="work-experience">
        <xsl:if test="resume/work-experiences">
            <fo:block font-family="Times New Roman" font-size="12pt" font-weight="bold"
                border-bottom="1pt solid black" padding-bottom="3pt" margin-bottom="6pt">
                Experience
            </fo:block>
            <xsl:for-each
                select="resume/work-experiences/job">
                <fo:block font-size="10pt" margin-bottom="6pt">
                    <fo:inline-container width="70%">
                        <xsl:if test="position and company">
                            <fo:block font-family="Times New Roman" font-weight="bold">
                                <xsl:value-of select="company" />
                            </fo:block>
                            <fo:block font-family="Times New Roman" font-weight="italic">
                                <xsl:value-of select="position" />
                            </fo:block>
                        </xsl:if>
                    </fo:inline-container>

                    <xsl:if test="start-date or end-date or location">
                        <fo:inline-container width="30%" text-align="right">
                            <xsl:if test="location">
                                <fo:block font-family="Times New Roman" font-style="italic">
                                    <xsl:value-of select="location" />
                                </fo:block>
                            </xsl:if>
                            <xsl:if test="start-date or end-date">
                                <fo:block font-family="Times New Roman" font-style="italic">
                                    <xsl:value-of select="start-date" /> - <xsl:value-of select="end-date" />
                                </fo:block>
                            </xsl:if>
                        </fo:inline-container>
                    </xsl:if>
                </fo:block>

                <xsl:if
                    test="responsibilities">
                    <fo:list-block font-family="Times New Roman" margin-left="20pt"
                        margin-bottom="10pt">
                        <xsl:for-each select="responsibilities/responsibility">
                            <fo:list-item>
                                <fo:list-item-label end-indent="label-end() - 15pt">
                                    <fo:block>•</fo:block>
                                </fo:list-item-label>
                                <fo:list-item-body start-indent="body-start() - 15pt">
                                    <fo:block font-family="Times New Roman" font-size="10pt">
                                        <xsl:value-of select="." />
                                    </fo:block>
                                </fo:list-item-body>
                            </fo:list-item>
                        </xsl:for-each>
                    </fo:list-block>
                </xsl:if>
            </xsl:for-each>
        </xsl:if>
    </xsl:template>
</xsl:stylesheet>