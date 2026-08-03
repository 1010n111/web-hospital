package com.xinhis.hospital.utils;

import cn.hutool.json.JSONArray;
import cn.hutool.json.JSONUtil;
import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.xinhis.hospital.vo.GlobalStudyVo;
import org.junit.jupiter.api.Test;
import org.xml.sax.SAXException;

import javax.xml.bind.JAXBException;
import javax.xml.parsers.ParserConfigurationException;

import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

/**
 * @author huangguochao
 * @date 2022/6/1 4:10 PM
 * @apiNote
 */
class XmlConvertUtilsTest {

    @Test
    void xmlToBean() throws JAXBException, ParserConfigurationException, SAXException, JsonProcessingException {
        String json = "[\n" +
                "\t{\n" +
                "\t\t\"PATIENTNO\": null,\n" +
                "\t\t\"PATIENTIDNUMBER\": \"410482194409161733\",\n" +
                "\t\t\"PATNAME\": \"余铁柱\",\n" +
                "\t\t\"SEX\": \"男\",\n" +
                "\t\t\"PATIENTID\": \"091441\",\n" +
                "\t\t\"REQ_PROC_ID\": \"90044509\",\n" +
                "\t\t\"SERV_REGNO\": \"d11bc2b0-8009-413e-91d1-e08cd19b3651\",\n" +
                "\t\t\"MODALITY\": \"DR\",\n" +
                "\t\t\"PLA_ORD_NUM\": \"000061127\",\n" +
                "\t\t\"HISID\": \"22011651\",\n" +
                "\t\t\"ACTION_DATE\": \"2022/5/27 9:23:22\",\n" +
                "\t\t\"ACCESSION_DATE\": \"2022/5/27 9:18:30\",\n" +
                "\t\t\"ISEXIGENCE\": \"false\",\n" +
                "\t\t\"ENROLDOCTOR\": \"赵相博\",\n" +
                "\t\t\"ADM_ID_ISS\": \"住院\",\n" +
                "\t\t\"ADM_ID\": \"2201165\",\n" +
                "\t\t\"BedNO\": \"235\",\n" +
                "\t\t\"PAT_AGE\": \"77岁\",\n" +
                "\t\t\"REQ_PROCNO\": \"87f50644-5a38-4a20-bb42-5e182911a711\",\n" +
                "\t\t\"STATUS\": \"已打印\",\n" +
                "\t\t\"PARTOFCHECK\": \"胸部\",\n" +
                "\t\t\"ALLPARTOFCHECK\": \"胸部\",\n" +
                "\t\t\"DIRECTION\": \"胸片放射正侧位\",\n" +
                "\t\t\"ALLDIRECTION\": \"胸片放射正侧位\",\n" +
                "\t\t\"STUDY_DATE\": \"2022/5/27 9:23:22\",\n" +
                "\t\t\"CHECKDATE\": \"2022/5/27 9:23:22\",\n" +
                "\t\t\"BIRTHDATE\": \"1944/9/16 0:00:00\",\n" +
                "\t\t\"IDCARDNO\": \"410482194409161733\",\n" +
                "\t\t\"TELEPHONE\": \"\",\n" +
                "\t\t\"ADDRESS\": \"\",\n" +
                "\t\t\"CHECKDOCTOR\": \"\",\n" +
                "\t\t\"REPORTNO\": \"bf084af2-1ae4-4a5e-8252-4a1333011e0c\",\n" +
                "\t\t\"REPORTDOCTOR\": \"赵相博\",\n" +
                "\t\t\"CHIEFDOCTOR\": \"\",\n" +
                "\t\t\"PRINTDOCTOR\": \"\",\n" +
                "\t\t\"FEE\": \"0\",\n" +
                "\t\t\"REQ_SERVICE\": \"全科医疗科\",\n" +
                "\t\t\"REQ_PHY_NAME\": \"闫强辉\",\n" +
                "\t\t\"STUDY_INS_UID\": \"1.2.840.31314.14143234.20220527000000.90044509\",\n" +
                "\t\t\"TRACEIDENTIFIER_ZC\": \"false\",\n" +
                "\t\t\"TRACEIDENTIFIER_XX\": \"false\",\n" +
                "\t\t\"TRACEIDENTIFIER_HZ\": \"false\",\n" +
                "\t\t\"REPORTID\": \"\",\n" +
                "\t\t\"OFDEPARTMENT\": \"FSK\",\n" +
                "\t\t\"ROOMNO\": \"\",\n" +
                "\t\t\"MODALITYNAME\": \"\",\n" +
                "\t\t\"MASCULINE\": \"阳性\",\n" +
                "\t\t\"REQ_PROC_LOC\": \"\",\n" +
                "\t\t\"PRINT_STATUS\": \"已打印\",\n" +
                "\t\t\"ISMARK\": \"\",\n" +
                "\t\t\"TOTALFEE\": \"0.0000\",\n" +
                "\t\t\"CRITICAL_STATUS\": \"\",\n" +
                "\t\t\"CONTENT_DATE\": \"2022-05-27 09:27:23\",\n" +
                "\t\t\"PRINTDATE\": \"2022-05-27 09:27:23\",\n" +
                "\t\t\"PREREPORTDOCTOR\": null,\n" +
                "\t\t\"PRECHIEFDOCTOR\": \"\",\n" +
                "\t\t\"FLATORPOWER\": \"\",\n" +
                "\t\t\"PAT_AGE2\": \"674520\",\n" +
                "\t\t\"FLOORNO\": \"\",\n" +
                "\t\t\"LAYERNO\": \"\",\n" +
                "\t\t\"REGIONNO\": \"\",\n" +
                "\t\t\"DORMITORYNO\": \"\",\n" +
                "\t\t\"ISSUEDATE\": \"2022/5/27 9:28:05\",\n" +
                "\t\t\"ISSUERNAME\": \"汝州市影像中心\",\n" +
                "\t\t\"ISSUEHOSPITALCODE\": \"1001\",\n" +
                "\t\t\"EYESEE\": \"\",\n" +
                "\t\t\"RESULT\": \"\",\n" +
                "\t\t\"METHOD\": \"\",\n" +
                "\t\t\"CHECKRESULT\": \"\",\n" +
                "\t\t\"TITLEONE\": \"检查方法\",\n" +
                "\t\t\"CONTENTONE\": \"  胸部正位片\\n颈椎正侧位\\n\",\n" +
                "\t\t\"TITLETWO\": \"影像所见\",\n" +
                "\t\t\"CONTENTTWO\": \"  两侧胸部基本对称，两肺野纹理增多、紊乱。主动脉影走形迂曲，气管及纵隔居中，心影大小可。两横膈光滑，肋膈角锐利。\\n  颈椎序列如常，生理曲度存在，部分椎体前缘稍尖，C6/7椎间隙变窄，余未见明显异常。\\n\",\n" +
                "\t\t\"TITLETHREE\": \"诊断结果\",\n" +
                "\t\t\"CONTENTTHREE\": \"1、双肺纹理增多、紊乱\\n2、颈椎病，请结合临床\\n\"\n" +
                "\t}\n" +
                "]";

        JSONArray array = JSONUtil.parseArray(json);
        List<GlobalStudyVo> vo = JSONUtil.toList(array, GlobalStudyVo.class);

        System.out.println(JSONUtil.toJsonStr(vo));

    }
}
