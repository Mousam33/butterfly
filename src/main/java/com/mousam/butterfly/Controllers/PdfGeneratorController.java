package com.mousam.butterfly.Controllers;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.mousam.butterfly.Models.Resume;
import com.mousam.butterfly.Services.PdfGenerator;
import com.mousam.butterfly.Services.ResumeUtils;

import org.springframework.web.bind.annotation.RequestBody;


@RestController
@RequestMapping("api/pdf")
public class PdfGeneratorController {
    @Autowired
    PdfGenerator pdfGenerator;
    @Autowired
    ResumeUtils xmlUtils;

    /*@PostMapping("/test")
    public ResponseEntity<byte[]> testPdf() throws FOPException, IOException {
        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_PDF);
        headers.setContentDispositionFormData("test-response", "test.pdf");
        headers.setCacheControl("must-revalidate, post-check=0, pre-check=0");
        return new ResponseEntity<>(pdfGenerator.createDynamicResumeFormat1("test-resume", "personal-info,work-experience,education,skills,projects,"), headers, HttpStatus.OK);
    }*/

    @PostMapping("/getResume")
    public ResponseEntity<byte[]> postMethodName(@RequestBody Resume resume) {
        try {
            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.APPLICATION_PDF);
            headers.setContentDispositionFormData("test-response", "test.pdf");
            headers.setCacheControl("must-revalidate, post-check=0, pre-check=0");
            return new ResponseEntity<>(pdfGenerator.createDynamicResumeFormat1(xmlUtils.convertAndSaveResume(resume), resume.getOrder()), headers, HttpStatus.OK);
        } catch(Exception e) {
            return new ResponseEntity<>(HttpStatus.BAD_REQUEST);
        }
    }
}