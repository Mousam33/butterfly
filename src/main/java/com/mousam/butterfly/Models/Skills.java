package com.mousam.butterfly.Models;

import java.util.List;

import com.fasterxml.jackson.dataformat.xml.annotation.JacksonXmlElementWrapper;
import com.fasterxml.jackson.dataformat.xml.annotation.JacksonXmlProperty;
import com.fasterxml.jackson.dataformat.xml.annotation.JacksonXmlRootElement;

import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
@JacksonXmlRootElement(localName = "skills")
class Skills {
    @JacksonXmlElementWrapper(useWrapping = false)
    @JacksonXmlProperty(localName = "skill-category")
    private List<SkillCategory> skillCategories;
}
