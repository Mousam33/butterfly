package com.mousam.butterfly.Models;

import java.util.List;

import com.fasterxml.jackson.dataformat.xml.annotation.JacksonXmlElementWrapper;
import com.fasterxml.jackson.dataformat.xml.annotation.JacksonXmlProperty;
import com.fasterxml.jackson.dataformat.xml.annotation.JacksonXmlRootElement;

import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
@JacksonXmlRootElement(localName = "education")
class Education {
    @JacksonXmlElementWrapper(useWrapping = false)
    @JacksonXmlProperty(localName = "school")
    private List<School> schools;
}
