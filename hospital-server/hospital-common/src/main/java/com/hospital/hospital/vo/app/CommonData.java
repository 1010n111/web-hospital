package com.hospital.server.vo.app;

import cn.hutool.core.lang.Pair;
import cn.hutool.core.map.MapUtil;

import java.util.Map;

/**
 * App 端公共字典定义。
 */
public interface CommonData {
    /** 卡类型名称映射。 */
    Map<Integer, String> CARD_TYPE_NAME = MapUtil.of(Pair.of(1, "身份证"), Pair.of(2, "港澳居民身份证"), Pair.of(3, "护照"), Pair.of(4, "军官证"), Pair.of(5, "台湾通行证"), Pair.of(6, "港澳通行证"), Pair.of(7, "出生医学证明"));
}
