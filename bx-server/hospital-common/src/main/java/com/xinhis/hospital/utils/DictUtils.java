package com.xinhis.hospital.utils;

import cn.hutool.core.collection.CollUtil;
import cn.hutool.core.lang.Validator;
import cn.hutool.core.util.StrUtil;
import com.xinhis.hospital.constant.Constants;
import com.xinhis.hospital.model.SysDictData;

import java.util.Collection;
import java.util.List;

/**
 * 字典缓存与翻译工具，缓存 key 统一前缀管理，不输出字典明细。
 */
public class DictUtils {
    public static final String SEPARATOR = ",";

    /** 写入字典缓存，避免记录字典值或完整 key。 */
    public static void setDictCache(String key, List<SysDictData> dictDatas) {
        SpringUtils.getBean(RedisCache.class).setCacheObject(getCacheKey(key), dictDatas);
    }

    /** 读取字典缓存，不展开敏感字典内容。 */
    public static List<SysDictData> getDictCache(String key) {
        Object cacheObj = SpringUtils.getBean(RedisCache.class).getCacheObject(getCacheKey(key));
        if (Validator.isNotNull(cacheObj)) {
            List<SysDictData> dictDatas = (List) cacheObj;
            return dictDatas;
        }
        return null;
    }

    /** 按字典值获取标签，支持分隔符分隔的多选值。 */
    public static String getDictLabel(String dictType, String dictValue) {
        return getDictLabel(dictType, dictValue, ",");
    }

    /** 按字典标签获取值，支持分隔符分隔的多选值。 */
    public static String getDictValue(String dictType, String dictLabel) {
        return getDictValue(dictType, dictLabel, ",");
    }

    /** 按字典值获取标签，支持分隔符分隔的多选值。 */
    public static String getDictLabel(String dictType, String dictValue, String separator) {
        StringBuilder propertyString = new StringBuilder();
        List<SysDictData> datas = getDictCache(dictType);
        // 支持逗号分隔的多选字典值，返回时保留相同分隔符。
        if (StrUtil.containsAny(separator, dictValue) && CollUtil.isNotEmpty(datas)) {
            for (SysDictData dict : datas) {
                String[] strArrSplit = dictValue.split(separator);
                int length = strArrSplit.length;
                int i = 0;
                while (true) {
                    if (i < length) {
                        String value = strArrSplit[i];
                        if (!value.equals(dict.getDictValue())) {
                            i++;
                        } else {
                            propertyString.append(dict.getDictLabel() + separator);
                            break;
                        }
                    }
                }
            }
        } else {
            for (SysDictData dict2 : datas) {
                if (dictValue.equals(dict2.getDictValue())) {
                    return dict2.getDictLabel();
                }
            }
        }
        return StrUtil.strip(propertyString.toString(), null, separator);
    }

    /** 按字典标签获取值，支持分隔符分隔的多选值。 */
    public static String getDictValue(String dictType, String dictLabel, String separator) {
        StringBuilder propertyString = new StringBuilder();
        List<SysDictData> datas = getDictCache(dictType);
        if (StrUtil.containsAny(separator, dictLabel) && CollUtil.isNotEmpty(datas)) {
            for (SysDictData dict : datas) {
                String[] strArrSplit = dictLabel.split(separator);
                int length = strArrSplit.length;
                int i = 0;
                while (true) {
                    if (i < length) {
                        String label = strArrSplit[i];
                        if (!label.equals(dict.getDictLabel())) {
                            i++;
                        } else {
                            propertyString.append(dict.getDictValue() + separator);
                            break;
                        }
                    }
                }
            }
            return StrUtil.strip(propertyString.toString(), null, separator);
        }
        return null;
    }

    /** 清理字典缓存命名空间，不打印具体 key。 */
    public static void clearDictCache() {
        Collection<String> keys = SpringUtils.getBean(RedisCache.class).keys("sys_dict:*");
        SpringUtils.getBean(RedisCache.class).deleteObject(keys);
    }

    /** 拼接字典缓存 key。 */
    public static String getCacheKey(String configKey) {
        return Constants.SYS_DICT_KEY + configKey;
    }
}
