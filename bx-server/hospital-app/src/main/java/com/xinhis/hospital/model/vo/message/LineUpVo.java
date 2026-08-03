package com.xinhis.hospital.model.vo.message;

import lombok.Data;

/**
 * 排队叫号消息视图。
 */
@Data
public class LineUpVo {
    /** 消息模板标识。 */
    private String key;
    /** 患者证件号。 */
    private String patientCardNo;
    /** 诊室名称。 */
    private String consultingRoom;
    /** 队列号。 */
    private String queueNumber;
    /** 科室名称。 */
    private String deptName;
    /** 医生姓名。 */
    private String doctor;

}
