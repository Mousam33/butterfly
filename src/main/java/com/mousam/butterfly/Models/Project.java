package com.mousam.butterfly.Models;

import java.util.List;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.dataformat.xml.annotation.JacksonXmlElementWrapper;
import com.fasterxml.jackson.dataformat.xml.annotation.JacksonXmlProperty;
import com.fasterxml.jackson.dataformat.xml.annotation.JacksonXmlRootElement;

import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
@JacksonXmlRootElement(localName = "project")
class Project {
    @JacksonXmlProperty(localName = "name")
    private String name;

    @JacksonXmlProperty(localName = "technologies")
    private String technologies;

    @JacksonXmlProperty(localName = "start-date")
    @JsonProperty("start-date")
    private String startDate;

    @JacksonXmlProperty(localName = "end-date")
    @JsonProperty("end-date")
    private String endDate;

    @JacksonXmlElementWrapper(localName = "responsibilities")
    @JacksonXmlProperty(localName = "responsibility")
    private List<String> responsibilities;
}
