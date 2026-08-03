package com.xinhis.hospital.service;

import lombok.RequiredArgsConstructor;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.baomidou.mybatisplus.core.conditions.update.UpdateWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.xinhis.hospital.base.AjaxResult;
import com.xinhis.hospital.exception.CustomException;
import com.xinhis.hospital.feign.HisRemoteService;
import com.xinhis.hospital.mapper.RegisterTypeMapper;
import com.xinhis.hospital.model.RegisterType;
import com.xinhis.hospital.vo.RespHisRegTypesVo;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 后台挂号类型服务，负责 HIS 号别同步、号别下拉和启停状态维护。
 */
@Service
@RequiredArgsConstructor
public class RegisterTypeService extends ServiceImpl<RegisterTypeMapper, RegisterType> {
    private static final Logger log = LoggerFactory.getLogger(RegisterTypeService.class);

    private final HisRemoteService hisRemoteService;

    /**
     * 从 HIS 同步号别费用和状态，已存在号别同步更新费用类字段。
     */
    public synchronized void syncHis() {
        long begin = System.currentTimeMillis();
        log.info("开始同步 HIS 挂号类型");
        AjaxResult<List<RespHisRegTypesVo>> ajaxResult = this.hisRemoteService.getHisRegTypes();
        if (ajaxResult == null || ajaxResult.getCode() != 0) {
            log.warn("同步 HIS 挂号类型失败，hisCode={}", ajaxResult == null ? null : ajaxResult.getCode());
            throw new CustomException("同步his失败" + (ajaxResult != null ? ajaxResult.getMsg() : ""));
        }
        List<RespHisRegTypesVo> list = ajaxResult.getData();
        int saveCount = 0;
        int updateCount = 0;
        for (RespHisRegTypesVo vo : list) {
            RegisterType registerType = getRegisterTypeByHisId(vo.getHis_reg_type_id());
            if (registerType == null) {
                RegisterType t = new RegisterType();
                t.setHisRegTypeId(vo.getHis_reg_type_id());
                t.setName(vo.getName());
                t.setRegisterFee(vo.getRegister_fee());
                t.setCheckFee(vo.getCheck_fee());
                t.setTypeCode(vo.getType_code());
                t.setRegType(Integer.valueOf(vo.getRegister_fee().doubleValue() > 0.0d ? 1 : 0));
                t.setStatus(vo.getSts());
                save(t);
                saveCount++;
            }
            if (registerType != null) {
                registerType.setName(vo.getName());
                registerType.setRegisterFee(vo.getRegister_fee());
                registerType.setCheckFee(vo.getCheck_fee());
                registerType.setRegType(Integer.valueOf(vo.getRegister_fee().doubleValue() > 0.0d ? 1 : 0));
                updateById(registerType);
                updateCount++;
            }
        }
        log.info("结束同步 HIS 挂号类型，hisCount={}，新增数量={}，更新数量={}，耗时={}ms", list == null ? 0 : list.size(), saveCount, updateCount, System.currentTimeMillis() - begin);
    }

    /* JADX WARN: Multi-variable type inference failed */
    private RegisterType getRegisterTypeByHisId(String hisRegTypeId) {
        LambdaQueryWrapper lqw = new LambdaQueryWrapper<RegisterType>().eq(RegisterType::getHisRegTypeId, hisRegTypeId);
        return getOne(lqw);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /**
     * 查询启用号别，供排班配置选择挂号类型。
     */
    public List<RegisterType> getRegisterTypeOptions() {
        LambdaQueryWrapper lqw = new LambdaQueryWrapper<RegisterType>().eq(RegisterType::getStatus, 0);
        return list(lqw);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /**
     * 更新号别启停状态，日志仅记录内部 ID 和目标状态。
     */
    public boolean updateStatus(Integer id, Integer status) {
        log.info("更新挂号类型状态，id={}，status={}", id, status);
        UpdateWrapper<RegisterType> updateWrapper = new UpdateWrapper<>();
        updateWrapper.lambda().eq(RegisterType::getId, id).set(RegisterType::getStatus, status);
        return update(updateWrapper);
    }
}
