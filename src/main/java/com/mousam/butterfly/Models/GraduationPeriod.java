package com.mousam.butterfly.Models;

import com.fasterxml.jackson.dataformat.xml.annotation.JacksonXmlProperty;
import com.fasterxml.jackson.dataformat.xml.annotation.JacksonXmlRootElement;

import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
@JacksonXmlRootElement(localName = "graduation-period")
class GraduationPeriod {
    @JacksonXmlProperty(localName = "start-date")
    private String startDate;

    @JacksonXmlProperty(localName = "end-date")
    private String endDate;
}
