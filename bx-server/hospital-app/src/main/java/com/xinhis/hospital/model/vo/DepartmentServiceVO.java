package com.xinhis.hospital.model.vo;

import cn.hutool.core.bean.BeanUtil;
import com.xinhis.hospital.model.Department;
import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.ToString;

import java.util.Objects;

/**
 * 科室服务视图对象集合。
 */
public interface DepartmentServiceVO {
    /**
     * 科室记录视图，附带是否存在子节点标记。
     */
    @Data
    @EqualsAndHashCode(callSuper = false)
    @ToString(callSuper = false)
    class DepartmentRecord extends Department {
        /**
         * 是否存在下级科室。
         */
        private boolean hasChildren;

        /**
         * 根据科室实体创建视图对象。
         *
         * @param department 科室实体
         * @return 科室记录视图
         */
        public static DepartmentRecord newInstance(Department department) {
            DepartmentRecord record = new DepartmentRecord();
            if (Objects.nonNull(department)) {
                BeanUtil.copyProperties(department, record);
            }
            return record;
        }
    }
}
