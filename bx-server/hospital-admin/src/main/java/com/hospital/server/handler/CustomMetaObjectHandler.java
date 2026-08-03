package com.hospital.server.handler;

import com.baomidou.mybatisplus.core.handlers.MetaObjectHandler;
import org.apache.ibatis.reflection.MetaObject;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.util.Date;

/**
 * MyBatis-Plus 公共字段自动填充处理器。
 *
 * <p>在新增和修改数据时，自动补充创建时间和更新时间。</p>
 */
public class CustomMetaObjectHandler implements MetaObjectHandler {
    private static final Logger log = LoggerFactory.getLogger(CustomMetaObjectHandler.class);

    /**
     * 新增数据时自动填充创建时间。
     */
    @Override // com.baomidou.mybatisplus.core.handlers.MetaObjectHandler
    public void insertFill(MetaObject metaObject) {
        if (metaObject.hasGetter("createTime") && metaObject.getValue("createTime") == null) {
            setFieldValByName("createTime", new Date(), metaObject);
            log.debug("自动填充创建时间，实体：{}", metaObject.getOriginalObject().getClass().getSimpleName());
        }
        if (!metaObject.hasGetter("createBy") || metaObject.getValue("createBy") == null) {
        }
    }

    /**
     * 修改数据时自动填充更新时间。
     */
    @Override // com.baomidou.mybatisplus.core.handlers.MetaObjectHandler
    public void updateFill(MetaObject metaObject) {
        if (!metaObject.hasGetter("updateBy") || metaObject.getValue("updateBy") == null) {
        }
        if (metaObject.hasGetter("updateTime") && metaObject.getValue("updateTime") == null) {
            setFieldValByName("updateTime", new Date(), metaObject);
            log.debug("自动填充更新时间，实体：{}", metaObject.getOriginalObject().getClass().getSimpleName());
        }
    }
}
