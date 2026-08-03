package com.xinhis.hospital.service.aliapp.dto;

import lombok.Data;

@Data
public class UploadDepartmentDTO {
    private String department_id;
    private String department_name;
    private String department_type;
    private String hospital_name;
    private String department_url;

}