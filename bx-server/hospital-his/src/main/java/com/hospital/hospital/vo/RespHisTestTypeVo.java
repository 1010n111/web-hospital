package com.hospital.server.vo;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

import java.io.Serializable;

@Data
public class RespHisTestTypeVo implements Serializable {

    @JsonProperty("FCalcFlag")
    private int fCalcFlag;

    @JsonProperty("FFeeItemID")
    private String fFeeItemID;

    @JsonProperty("FItemCheckTypeId")
    private int fItemCheckTypeId;

    @JsonProperty("FItemClassTypeId")
    private int fItemClassTypeId;

    @JsonProperty("FItemId")
    private String fItemId;

    @JsonProperty("FItemSampleTubeType")
    private int fItemSampleTubeType;

    @JsonProperty("FItemTypeID")
    private String fItemTypeID;

    @JsonProperty("FName")
    private String fName;

    @JsonProperty("FNumber")
    private String fNumber;

    @JsonProperty("FPrice")
    private Float fPrice;

    @JsonProperty("FUnit")
    private String fUnit;

    @JsonProperty("FValid")
    private Boolean fValid;

}