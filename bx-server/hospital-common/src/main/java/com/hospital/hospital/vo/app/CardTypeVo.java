package com.hospital.server.vo.app;

import lombok.Data;

import java.util.ArrayList;
import java.util.List;

@Data
/**
 * 卡类型展示项。
 */
public class CardTypeVo {
    /** 本地卡类型列表。 */
    public static final List<CardTypeVo> LocalTypeList = new ArrayList();

    static {
        LocalTypeList.add(new CardTypeVo(1, "居民身份证"));
        LocalTypeList.add(new CardTypeVo(2, "居民户口本"));
        LocalTypeList.add(new CardTypeVo(3, "护照"));
        LocalTypeList.add(new CardTypeVo(4, "中国人民解放军军人身份证件"));
        LocalTypeList.add(new CardTypeVo(5, "中国人民武装警察身份证件"));
        LocalTypeList.add(new CardTypeVo(6, "港澳居民来往内地通行证"));
        LocalTypeList.add(new CardTypeVo(7, "台湾居民来往大陆通行证"));
        LocalTypeList.add(new CardTypeVo(8, "其他"));
        LocalTypeList.add(new CardTypeVo(9, "外国人永久居留证"));
    }

    /** 卡类型编码。 */
    private Integer type;
    /** 卡类型名称。 */
    private String text;

    /**
     * 构造卡类型项。
     */
    public CardTypeVo(final Integer type, final String text) {
        this.type = type;
        this.text = text;
    }

}
