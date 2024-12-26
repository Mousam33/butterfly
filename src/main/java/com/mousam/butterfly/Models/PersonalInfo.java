package com.mousam.butterfly.Models;

import com.fasterxml.jackson.annotation.JsonRootName;
import com.fasterxml.jackson.dataformat.xml.annotation.JacksonXmlProperty;

import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
@JsonRootName("personal-info")
public class PersonalInfo {
    @JacksonXmlProperty(localName = "full-name")
    private String fullName;

    @JacksonXmlProperty(localName = "contact")
    private Contact contact;
}
