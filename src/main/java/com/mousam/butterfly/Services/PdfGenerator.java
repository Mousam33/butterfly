package com.mousam.butterfly.Services;

import org.springframework.stereotype.Service;
import org.apache.fop.apps.*;
import javax.xml.transform.*;
import javax.xml.transform.sax.SAXResult;
import javax.xml.transform.stream.StreamSource;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.IOException;

@Service
public class PdfGenerator {

    private final FopFactory  fopFactory;
    private final FOUserAgent foUserAgent;
    private final TransformerFactory transformerFactory;

    PdfGenerator() {
        fopFactory  = FopFactory.newInstance(new File(".").toURI());
        foUserAgent = fopFactory.newFOUserAgent();
        transformerFactory = TransformerFactory.newInstance();
    }

    public byte[] createDynamicResumeFormat1(String resumeID, String sectionOrder) throws IOException, FOPException {
        try (ByteArrayOutputStream out = new ByteArrayOutputStream()) {
            Source xsl = new StreamSource(new File("WebContent/Resume/resume-template.xsl"));
            Source src = new StreamSource(new File(String.format("WebContent/ButterflyXML/%s.xml", resumeID)));
            Fop fop = fopFactory.newFop(MimeConstants.MIME_PDF, foUserAgent, out);
            Result res = new SAXResult(fop.getDefaultHandler());
            Transformer transformer = transformerFactory.newTransformer(xsl);
            transformer.setParameter("section-order", sectionOrder);
            transformer.transform(src, res);
            return out.toByteArray();
        } 
        catch (TransformerException e) {
            throw new RuntimeException(e);
        }
    }

}