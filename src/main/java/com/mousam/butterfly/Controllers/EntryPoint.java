package com.mousam.butterfly.Controllers;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;


@Controller
public class EntryPoint {
    @GetMapping("/")
    public String home() {
        return "index";
    }
}
