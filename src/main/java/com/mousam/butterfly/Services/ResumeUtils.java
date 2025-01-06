package com.mousam.butterfly.Services;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.UUID;

import org.springframework.stereotype.Service;

import com.fasterxml.jackson.annotation.JsonInclude;
import com.fasterxml.jackson.databind.SerializationFeature;
import com.fasterxml.jackson.dataformat.xml.XmlMapper;
import com.mousam.butterfly.Models.Resume;

@Service
public class ResumeUtils {
    private final XmlMapper xmlMapper;

    private String storageDirectory;

    public ResumeUtils() {
        xmlMapper = new XmlMapper();
        xmlMapper.setSerializationInclusion(JsonInclude.Include.NON_EMPTY);
        xmlMapper.enable(SerializationFeature.INDENT_OUTPUT);
        storageDirectory = "WebContent/ButterflyXML";
    }

        public String convertAndSaveResume(Resume resume) {
        try {
            UUID uuid = UUID.fromString("aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa"); //.randomUUID();
            Path directoryPath = Paths.get(storageDirectory);
            Files.createDirectories(directoryPath);
            String xmlContent = xmlMapper.writeValueAsString(resume);
            Path filePath = directoryPath.resolve(uuid.toString() + ".xml");
            Files.writeString(filePath, xmlContent);
            return uuid.toString();
        } catch (IOException e) {
            throw new IllegalStateException("Error while conversion");
        }
    }
}
