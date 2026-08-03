package com.xinhis.hospital.utils;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.xml.sax.InputSource;

import javax.xml.bind.JAXBContext;
import javax.xml.bind.Unmarshaller;
import javax.xml.parsers.SAXParserFactory;
import javax.xml.transform.sax.SAXSource;
import java.io.StringReader;

/**
 * XML 转换工具。
 * 注意：不输出原始 XML 内容，避免敏感数据泄露。
 */
public class XmlConvertUtils {
    private static final Logger log = LoggerFactory.getLogger(XmlConvertUtils.class);

    /**
     * 将 XML 转为 JAXB 对象，失败返回 null。
     */
    public static <T> T xmlToBean(String str, Class<T> cls) {
        Object objUnmarshal = null;
        try {
            Unmarshaller unmarshallerCreateUnmarshaller = JAXBContext.newInstance((Class<?>[]) new Class[]{cls}).createUnmarshaller();
            StringReader stringReader = new StringReader(str);
            SAXParserFactory sAXParserFactoryNewInstance = SAXParserFactory.newInstance();
            sAXParserFactoryNewInstance.setNamespaceAware(false);
            objUnmarshal = unmarshallerCreateUnmarshaller.unmarshal(new SAXSource(sAXParserFactoryNewInstance.newSAXParser().getXMLReader(), new InputSource(stringReader)));
        } catch (Exception e) {
            log.error("XML 转 Bean 失败，targetClass={}", cls == null ? "" : cls.getName(), e);
        }
        return (T) objUnmarshal;
    }
}
