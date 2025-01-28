<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" 
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:fo="http://www.w3.org/1999/XSL/Format">

    <!-- Import all section templates -->
    <xsl:import href="personal-info.xsl"/>
    <xsl:import href="work-experience.xsl"/>
    <xsl:import href="education.xsl"/>
    <xsl:import href="projects.xsl"/>
    <xsl:import href="skills.xsl"/>
    <xsl:import href="summary.xsl"/>

    <!-- Parameter for section order -->
    <xsl:param name="section-order">
    </xsl:param>

    <xsl:template match="/">
        <fo:root>
            <fo:layout-master-set>
                <fo:simple-page-master master-name="resume-page" page-width="8.5in" page-height="11in">
                    <fo:region-body margin="0.5in"/>
                </fo:simple-page-master>
            </fo:layout-master-set>
            
            <fo:page-sequence master-reference="resume-page">
                <fo:flow flow-name="xsl-region-body">
                    <!-- Dynamic section rendering based on section-order parameter -->
                    <xsl:call-template name="render-sections">
                        <xsl:with-param name="sections" select="$section-order"/>
                    </xsl:call-template>
                </fo:flow>
            </fo:page-sequence>
        </fo:root>
    </xsl:template>
    
    <!-- Template to dynamically render sections -->
    <xsl:template name="render-sections">
        <xsl:param name="sections"/>

        <xsl:variable name="section" select="substring-before($sections, ',')"/>
        <xsl:variable name="remaining-sections" select="substring-after($sections, ',')"/>

        <xsl:choose>
            <xsl:when test="$section = 'personal-info'">
                <xsl:call-template name="personal-info"/>
            </xsl:when>
            <xsl:when test="$section = 'work-experience'">
                <xsl:call-template name="work-experience"/>
            </xsl:when>
            <xsl:when test="$section = 'education'">
                <xsl:call-template name="education"/>
            </xsl:when>
            <xsl:when test="$section = 'projects'">
                <xsl:call-template name="projects"/>
            </xsl:when>
            <xsl:when test="$section = 'skills'">
                <xsl:call-template name="skills"/>
            </xsl:when>
            <xsl:when test="$section = 'summary'">
                <xsl:call-template name="summary"/>
            </xsl:when>
        </xsl:choose>

        <!-- Recursively process remaining sections if any -->
        <xsl:if test="contains($sections, ',')">
            <xsl:call-template name="render-sections">
                <xsl:with-param name="sections" select="$remaining-sections"/>
            </xsl:call-template>
        </xsl:if>
    </xsl:template>
</xsl:stylesheet>