package com.mousam.butterfly.Models;

import com.fasterxml.jackson.dataformat.xml.annotation.JacksonXmlProperty;
import com.fasterxml.jackson.dataformat.xml.annotation.JacksonXmlRootElement;

import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
@JacksonXmlRootElement(localName = "school")
class School {
    @JacksonXmlProperty(localName = "university")
    private String university;

    @JacksonXmlProperty(localName = "location")
    private String location;

    @JacksonXmlProperty(localName = "degree")
    private String degree;

    @JacksonXmlProperty(localName = "graduation-period")
    private GraduationPeriod graduationPeriod;
}
