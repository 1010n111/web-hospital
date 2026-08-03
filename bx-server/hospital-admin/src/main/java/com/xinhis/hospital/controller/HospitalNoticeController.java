package com.xinhis.hospital.controller;

import lombok.RequiredArgsConstructor;
import cn.hutool.core.bean.BeanUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.xinhis.hospital.base.AjaxResult;
import com.xinhis.hospital.base.BaseController;
import com.xinhis.hospital.domain.TableDataInfo;
import com.xinhis.hospital.model.HospitalNotice;
import com.xinhis.hospital.service.HospitalNoticeService;
import com.xinhis.hospital.utils.PageUtils;
import com.xinhis.hospital.vo.HospitalNoticeVo;
import org.apache.commons.lang3.StringUtils;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;

/**
 * 医院公告管理控制器。
 */
@RequestMapping({"/t/hospital/notice"})
@RestController
@RequiredArgsConstructor
public class HospitalNoticeController extends BaseController {

    private final HospitalNoticeService hospitalNoticeService;

    /* JADX WARN: Multi-variable type inference failed */
    /**
     * 分页查询公告列表。
     */
    @RequestMapping({"/list"})
    @PreAuthorize("@ss.hasPermi('t:hospital:notice:list')")
    public TableDataInfo list(HospitalNotice hospitalNotice) {
        LambdaQueryWrapper lqw = new LambdaQueryWrapper<HospitalNotice>().orderByDesc(HospitalNotice::getId);
        Page page = this.hospitalNoticeService.page(PageUtils.buildPage(), lqw);
        return PageUtils.buildDataInfo(page);
    }

    /**
     * 根据ID查询公告。
     */
    @RequestMapping({"/getById"})
    public AjaxResult getById(Long id) {
        return AjaxResult.success(this.hospitalNoticeService.getById(id));
    }

    /**
     * 新增公告。
     */
    @PostMapping({"/save"})
    @PreAuthorize("@ss.hasPermi('t:hospital:notice:save')")
    public AjaxResult save(@RequestBody HospitalNoticeVo vo) {
        AjaxResult validationResult = this.validate(vo);
        if (validationResult != null) {
            return validationResult;
        }
        HospitalNotice t = new HospitalNotice();
        BeanUtil.copyProperties(vo, t);
        return toAjax(this.hospitalNoticeService.save(t));
    }

    /**
     * 修改公告。
     */
    @PostMapping({"/update"})
    @PreAuthorize("@ss.hasPermi('t:hospital:notice:update')")
    public AjaxResult update(@RequestBody HospitalNoticeVo vo) {
        AjaxResult validationResult = this.validate(vo);
        if (validationResult != null) {
            return validationResult;
        }
        HospitalNotice t = new HospitalNotice();
        BeanUtil.copyProperties(vo, t);
        return toAjax(this.hospitalNoticeService.updateById(t));
    }

    private AjaxResult validate(HospitalNoticeVo vo) {
        if (vo == null) {
            return AjaxResult.error("请求参数不能为空");
        }
        if (StringUtils.isBlank(vo.getTitle())) {
            return AjaxResult.error("公告标题不能为空");
        }
        if (StringUtils.isBlank(vo.getContent())) {
            return AjaxResult.error("公告内容不能为空");
        }
        if (vo.getPublishStatus() == null) {
            return AjaxResult.error("发布状态不能为空");
        }
        if (vo.getPublishTime() == null) {
            return AjaxResult.error("发布时间不能为空");
        }
        if (vo.getExpireTime() == null) {
            return AjaxResult.error("过期时间不能为空");
        }
        return null;
    }

    /**
     * 删除公告。
     */
    @PostMapping({"/removeById"})
    @PreAuthorize("@ss.hasPermi('t:hospital:notice:remove')")
    public AjaxResult removeById(Long id) {
        return toAjax(this.hospitalNoticeService.removeById(id));
    }
}
