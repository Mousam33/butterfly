package com.mousam.butterfly.Models;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.dataformat.xml.annotation.JacksonXmlProperty;
import com.fasterxml.jackson.dataformat.xml.annotation.JacksonXmlRootElement;

import lombok.EqualsAndHashCode;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
@EqualsAndHashCode
@JacksonXmlRootElement(localName = "resume")
public class Resume {
    @JacksonXmlProperty(localName = "personal-info")
    @JsonProperty("personal-info")
    private PersonalInfo personalInfo;

    @JacksonXmlProperty(localName = "summary")
    private String summary;

    @JacksonXmlProperty(localName = "education")
    private Education education;

    @JacksonXmlProperty(localName = "work-experiences")
    private WorkExperiences workExperiences;

    @JacksonXmlProperty(localName = "projects")
    private Projects projects;

    @JacksonXmlProperty(localName = "skills")
    private Skills skills;

    @JacksonXmlProperty(localName = "order")
    private String order;
}
