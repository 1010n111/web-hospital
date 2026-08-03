package com.hospital.server.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.hospital.server.base.AjaxResult;
import com.hospital.server.exception.CustomException;
import com.hospital.server.model.Patient;
import com.hospital.server.model.User;
import com.hospital.server.model.vo.HisRefundVo;
import com.hospital.server.model.vo.message.*;
import com.hospital.server.service.weapp.HisRefundService;
import com.hospital.server.service.weapp.PatientService;
import com.hospital.server.service.weapp.UserService;
import com.hospital.server.utils.IpUtils;
import me.chanjar.weixin.common.error.WxErrorException;
import me.chanjar.weixin.mp.api.WxMpService;
import me.chanjar.weixin.mp.bean.template.WxMpTemplateData;
import me.chanjar.weixin.mp.bean.template.WxMpTemplateMessage;
import org.apache.commons.lang3.StringUtils;
import org.apache.xmlbeans.XmlErrorCodes;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@RestController
public class HisRemoteController {
    private static final Logger log = LoggerFactory.getLogger(HisRemoteController.class);

    @Resource
    private HisRefundService hisRefundService;

    @Resource
    private WxMpService wxMpService;

    @Resource
    private PatientService patientService;

    @Resource
    private UserService userService;

    /**
     * 接收HIS挂号费退款请求。
     */
    @RequestMapping({"/register"})
    public AjaxResult cancelRegister(HttpServletRequest request, @RequestBody HisRefundVo vo) {
        AjaxResult ajaxResult;
        log.info("收到HIS挂号费退款请求，ip:{}，payRecordId:{}，refundAmount:{}", IpUtils.getIpAddr(request), vo == null ? null : vo.getPayRecordId(), vo == null ? null : vo.getRefundAmount());
        if (!IpUtils.internalIp(IpUtils.getIpAddr(request))) {
            log.warn("HIS挂号费退款非法来源，ip:{}，payRecordId:{}", IpUtils.getIpAddr(request), vo == null ? null : vo.getPayRecordId());
            return AjaxResult.error("非法请求~");
        }
        if (vo == null || StringUtils.isBlank(vo.getPayRecordId()) || vo.getRefundAmount() == null || vo.getRefundAmount().doubleValue() <= 0.0d) {
            return AjaxResult.error("参数非法~");
        }
        try {
            String refundId = this.hisRefundService.cancelRegister(vo);
            ajaxResult = AjaxResult.success(refundId);
        } catch (CustomException ex) {
            ajaxResult = AjaxResult.error(ex.getMessage());
        } catch (Exception ex2) {
            log.error(vo.getPayRecordId() + ":退费异常", ex2);
            ajaxResult = AjaxResult.error(ex2.getMessage());
        }
        return ajaxResult;
    }

    /**
     * 接收HIS门诊费退款请求。
     */
    @RequestMapping({"/his/toHis/refund/outpatient"})
    public AjaxResult outpatientRefund(HttpServletRequest request, @RequestBody HisRefundVo vo) {
        AjaxResult ajaxResult;
        log.info("收到HIS门诊费退款请求，ip:{}，payRecordId:{}，refundAmount:{}", IpUtils.getIpAddr(request), vo == null ? null : vo.getPayRecordId(), vo == null ? null : vo.getRefundAmount());
        if (!IpUtils.internalIp(IpUtils.getIpAddr(request))) {
            log.warn("HIS门诊费退款非法来源，ip:{}，payRecordId:{}", IpUtils.getIpAddr(request), vo == null ? null : vo.getPayRecordId());
            return AjaxResult.error("非法请求~");
        }
        if (vo == null || StringUtils.isBlank(vo.getPayRecordId()) || vo.getRefundAmount() == null || vo.getRefundAmount().doubleValue() <= 0.0d) {
            return AjaxResult.error("门诊退费参数非法~");
        }
        try {
            Object refundId = this.hisRefundService.patientRefund(vo);
            Map<String, Object> data = new HashMap<>();
            data.put("refund", refundId);
            ajaxResult = AjaxResult.success(data);
        } catch (CustomException ex) {
            ajaxResult = AjaxResult.error(ex.getMessage());
        } catch (Exception ex2) {
            log.error("门诊退费异常！OutTradeNo{}", vo.getPayRecordId(), ex2);
            ajaxResult = AjaxResult.error(ex2.getMessage());
        }
        return ajaxResult;
    }

    /**
     * 接收HIS住院押金退款请求。
     */
    @RequestMapping({"/his/toHis/refund/inpatient"})
    public AjaxResult inpatientRefund(HttpServletRequest request, @RequestBody HisRefundVo vo) {
        AjaxResult ajaxResult;
        log.info("收到HIS住院押金退款请求，ip:{}，payRecordId:{}，refundAmount:{}", IpUtils.getIpAddr(request), vo == null ? null : vo.getPayRecordId(), vo == null ? null : vo.getRefundAmount());
        if (!IpUtils.internalIp(IpUtils.getIpAddr(request))) {
            log.warn("HIS住院押金退款非法来源，ip:{}，payRecordId:{}", IpUtils.getIpAddr(request), vo == null ? null : vo.getPayRecordId());
            return AjaxResult.error("非法请求~");
        }
        if (vo == null || StringUtils.isBlank(vo.getPayRecordId()) || vo.getRefundAmount() == null || vo.getRefundAmount().doubleValue() <= 0.0d) {
            return AjaxResult.error("门诊退费参数非法~");
        }
        try {
            Object refundId = this.hisRefundService.inpatientRefund(vo);
            Map<String, Object> data = new HashMap<>();
            data.put("refund", refundId);
            ajaxResult = AjaxResult.success(data);
        } catch (CustomException ex) {
            ajaxResult = AjaxResult.error(ex.getMessage());
        } catch (Exception ex2) {
            log.error("住院退费异常！OutTradeNo{}", vo.getPayRecordId(), ex2);
            ajaxResult = AjaxResult.error(ex2.getMessage());
        }
        return ajaxResult;
    }

    /**
     * 接收HIS公众号通用消息推送。
     */
    /* JADX WARN: Multi-variable type inference failed */
    @RequestMapping({"/his/toHis/message/inform"})
    public AjaxResult messageInform(HttpServletRequest request, @RequestBody MessageVO vo) {
        log.info("收到HIS 公众号消息推送请求 ip:{} key:{}", IpUtils.getIpAddr(request), vo == null ? null : vo.getKey());
        if (!IpUtils.internalIp(IpUtils.getIpAddr(request))) {
            return AjaxResult.error("非法请求~");
        }
        if (vo == null || StringUtils.isBlank(vo.getKey()) || vo.getPatientCardNo() == null || vo.getParams() == null) {
            return AjaxResult.error("消息推送参数非法~");
        }
        String patientCardNo = vo.getPatientCardNo();
        List<Patient> list = this.patientService.list(new LambdaQueryWrapper<Patient>().eq(Patient::getCardNo, patientCardNo));
        if (list.isEmpty()) {
            return AjaxResult.error("没找到此人绑定的公众号！");
        }
        list.forEach(item -> {
            User user = this.userService.getOne(new LambdaQueryWrapper<User>().eq(User::getId, item.getUserId()));
            WxMpTemplateMessage templateMessage = WxMpTemplateMessage.builder().toUser(user.getOpenid()).templateId(vo.getKey()).build();
            Map<String, String> params = vo.getParams();
            templateMessage.addData(new WxMpTemplateData("name", item.getName())).addData(new WxMpTemplateData("kName", params.get("keyword1"))).addData(new WxMpTemplateData("address", params.get("keyword2"))).addData(new WxMpTemplateData(XmlErrorCodes.DATE, params.get("keyword3"))).addData(new WxMpTemplateData("notes", params.get("keyword4")));
            try {
                this.wxMpService.getTemplateMsgService().sendTemplateMsg(templateMessage);
            } catch (WxErrorException e) {
                throw new RuntimeException(e);
            } catch (Exception ex) {
                log.error(":消息推送异常", ex);
            }
        });
        AjaxResult ajaxResult = AjaxResult.success("发送消息成功");
        return ajaxResult;
    }

    /**
     * 接收HIS公众号门诊待缴费消息推送。
     */
    /* JADX WARN: Multi-variable type inference failed */
    @RequestMapping({"/his/toHis/message/noPayInform"})
    public AjaxResult noPayInform(HttpServletRequest request, @RequestBody OutpatientPay vo) {
        log.info("收到HIS 公众号门诊代缴费消息推送接口 ip:{} key:{}", IpUtils.getIpAddr(request), vo == null ? null : vo.getKey());
        if (!IpUtils.internalIp(IpUtils.getIpAddr(request))) {
            return AjaxResult.error("非法请求~");
        }
        if (vo == null || StringUtils.isBlank(vo.getKey()) || vo.getPatientCardNo() == null) {
            return AjaxResult.error("消息推送参数非法~");
        }
        String patientCardNo = vo.getPatientCardNo();
        List<Patient> list = this.patientService.list(new LambdaQueryWrapper<Patient>().eq(Patient::getCardNo, patientCardNo));
        if (list.isEmpty()) {
            return AjaxResult.error("没找到此人绑定的公众号！");
        }
        list.forEach(item -> {
            User user = this.userService.getOne(new LambdaQueryWrapper<User>().eq(User::getId, item.getUserId()));
            WxMpTemplateMessage templateMessage = WxMpTemplateMessage.builder().toUser(user.getOpenid()).templateId(vo.getKey()).build();
            templateMessage.addData(new WxMpTemplateData("thing13", item.getName())).addData(new WxMpTemplateData("amount3", vo.getMoney())).addData(new WxMpTemplateData("thing4", "门诊费用")).addData(new WxMpTemplateData("thing15", vo.getDoctor())).addData(new WxMpTemplateData("thing7", vo.getDeptName()));
            try {
                this.wxMpService.getTemplateMsgService().sendTemplateMsg(templateMessage);
            } catch (WxErrorException e) {
                throw new RuntimeException(e);
            } catch (Exception ex) {
                log.error(":消息推送异常", ex);
            }
        });
        AjaxResult ajaxResult = AjaxResult.success("发送消息成功");
        return ajaxResult;
    }

    /**
     * 接收HIS公众号检查报告发布消息推送。
     */
    /* JADX WARN: Multi-variable type inference failed */
    @RequestMapping({"/his/toHis/message/checksInform"})
    public AjaxResult checksInform(HttpServletRequest request, @RequestBody ChecksInform vo) {
        log.info("收到HIS 公众号检查报告发布消息推送接口 ip:{} key:{} checkNo:{}", IpUtils.getIpAddr(request), vo == null ? null : vo.getKey(), vo == null ? null : vo.getCheckNo());
        if (!IpUtils.internalIp(IpUtils.getIpAddr(request))) {
            return AjaxResult.error("非法请求~");
        }
        if (vo == null || StringUtils.isBlank(vo.getKey()) || vo.getPatientCardNo() == null) {
            return AjaxResult.error("消息推送参数非法~");
        }
        String patientCardNo = vo.getPatientCardNo();
        List<Patient> list = this.patientService.list(new LambdaQueryWrapper<Patient>().eq(Patient::getCardNo, patientCardNo));
        if (list.isEmpty()) {
            return AjaxResult.error("没找到此人绑定的公众号！");
        }
        list.forEach(item -> {
            User user = this.userService.getOne(new LambdaQueryWrapper<User>().eq(User::getId, item.getUserId()));
            WxMpTemplateMessage templateMessage = WxMpTemplateMessage.builder().toUser(user.getOpenid()).templateId(vo.getKey()).build();
            templateMessage.addData(new WxMpTemplateData("thing3", item.getName())).addData(new WxMpTemplateData("thing5", vo.getCheckItem())).addData(new WxMpTemplateData("time14", vo.getCheckDate())).addData(new WxMpTemplateData("character_string9", vo.getCheckNo()));
            try {
                this.wxMpService.getTemplateMsgService().sendTemplateMsg(templateMessage);
            } catch (WxErrorException e) {
                throw new RuntimeException(e);
            } catch (Exception ex) {
                log.error(":消息推送异常", ex);
            }
        });
        AjaxResult ajaxResult = AjaxResult.success("发送消息成功");
        return ajaxResult;
    }

    /**
     * 接收HIS公众号检验报告发布消息推送。
     */
    /* JADX WARN: Multi-variable type inference failed */
    @RequestMapping({"/his/toHis/message/examineInform"})
    public AjaxResult examineInform(HttpServletRequest request, @RequestBody ChecksInform vo) {
        log.info("收到HIS 公众号检验报告发布消息推送接口 ip:{} key:{} checkNo:{}", IpUtils.getIpAddr(request), vo == null ? null : vo.getKey(), vo == null ? null : vo.getCheckNo());
        if (!IpUtils.internalIp(IpUtils.getIpAddr(request))) {
            return AjaxResult.error("非法请求~");
        }
        if (vo == null || StringUtils.isBlank(vo.getKey()) || vo.getPatientCardNo() == null) {
            return AjaxResult.error("消息推送参数非法~");
        }
        String patientCardNo = vo.getPatientCardNo();
        List<Patient> list = this.patientService.list(new LambdaQueryWrapper<Patient>().eq(Patient::getCardNo, patientCardNo));
        if (list.isEmpty()) {
            return AjaxResult.error("没找到此人绑定的公众号！");
        }
        list.forEach(item -> {
            User user = this.userService.getOne(new LambdaQueryWrapper<User>().eq(User::getId, item.getUserId()));
            WxMpTemplateMessage templateMessage = WxMpTemplateMessage.builder().toUser(user.getOpenid()).templateId(vo.getKey()).build();
            templateMessage.addData(new WxMpTemplateData("thing3", item.getName())).addData(new WxMpTemplateData("thing5", vo.getCheckItem())).addData(new WxMpTemplateData("time14", vo.getCheckDate())).addData(new WxMpTemplateData("character_string9", vo.getCheckNo()));
            try {
                this.wxMpService.getTemplateMsgService().sendTemplateMsg(templateMessage);
            } catch (WxErrorException e) {
                throw new RuntimeException(e);
            } catch (Exception ex) {
                log.error(":消息推送异常", ex);
            }
        });
        AjaxResult ajaxResult = AjaxResult.success("发送消息成功");
        return ajaxResult;
    }

    /**
     * 接收HIS公众号住院押金不足消息推送。
     */
    /* JADX WARN: Multi-variable type inference failed */
    @RequestMapping({"/his/toHis/message/depositInform"})
    public AjaxResult depositInform(HttpServletRequest request, @RequestBody InpatientPay vo) {
        log.info("收到HIS 公众号住院押金不足消息推送接口 ip:{} key:{} inpatientNo:{}", IpUtils.getIpAddr(request), vo == null ? null : vo.getKey(), vo == null ? null : vo.getInpatientNo());
        if (!IpUtils.internalIp(IpUtils.getIpAddr(request))) {
            return AjaxResult.error("非法请求~");
        }
        if (vo == null || StringUtils.isBlank(vo.getKey()) || vo.getPatientCardNo() == null) {
            return AjaxResult.error("消息推送参数非法~");
        }
        String patientCardNo = vo.getPatientCardNo();
        List<Patient> list = this.patientService.list(new LambdaQueryWrapper<Patient>().eq(Patient::getCardNo, patientCardNo));
        if (list.isEmpty()) {
            return AjaxResult.error("没找到此人绑定的公众号！");
        }
        list.forEach(item -> {
            User user = this.userService.getOne(new LambdaQueryWrapper<User>().eq(User::getId, item.getUserId()));
            WxMpTemplateMessage templateMessage = WxMpTemplateMessage.builder().toUser(user.getOpenid()).templateId(vo.getKey()).build();
            templateMessage.addData(new WxMpTemplateData("thing13", item.getName())).addData(new WxMpTemplateData("character_string12", vo.getInpatientNo())).addData(new WxMpTemplateData("thing4", "住院押金不足")).addData(new WxMpTemplateData("amount6", vo.getBalance()));
            try {
                this.wxMpService.getTemplateMsgService().sendTemplateMsg(templateMessage);
            } catch (WxErrorException e) {
                throw new RuntimeException(e);
            } catch (Exception ex) {
                log.error(":消息推送异常", ex);
            }
        });
        AjaxResult ajaxResult = AjaxResult.success("发送消息成功");
        return ajaxResult;
    }

    /**
     * 接收HIS公众号医技报告发布消息推送。
     */
    /* JADX WARN: Multi-variable type inference failed */
    @RequestMapping({"/his/toHis/message/medicalTechnologyInform"})
    public AjaxResult medicalTechnologyInform(HttpServletRequest request, @RequestBody OutpatientPay vo) {
        log.info("收到HIS 公众号医技报告发布提消息推送接口 ip:{} key:{}", IpUtils.getIpAddr(request), vo == null ? null : vo.getKey());
        if (!IpUtils.internalIp(IpUtils.getIpAddr(request))) {
            return AjaxResult.error("非法请求~");
        }
        if (vo == null || StringUtils.isBlank(vo.getKey()) || vo.getPatientCardNo() == null) {
            return AjaxResult.error("消息推送参数非法~");
        }
        String patientCardNo = vo.getPatientCardNo();
        List<Patient> list = this.patientService.list(new LambdaQueryWrapper<Patient>().eq(Patient::getCardNo, patientCardNo));
        if (list.isEmpty()) {
            return AjaxResult.error("没找到此人绑定的公众号！");
        }
        list.forEach(item -> {
            User user = this.userService.getOne(new LambdaQueryWrapper<User>().eq(User::getId, item.getUserId()));
            WxMpTemplateMessage templateMessage = WxMpTemplateMessage.builder().toUser(user.getOpenid()).templateId(vo.getKey()).build();
            templateMessage.addData(new WxMpTemplateData("name", item.getName())).addData(new WxMpTemplateData("notes", vo.getDeptName()));
            try {
                this.wxMpService.getTemplateMsgService().sendTemplateMsg(templateMessage);
            } catch (WxErrorException e) {
                throw new RuntimeException(e);
            } catch (Exception ex) {
                log.error(":消息推送异常", ex);
            }
        });
        AjaxResult ajaxResult = AjaxResult.success("发送消息成功");
        return ajaxResult;
    }

    /**
     * 接收HIS公众号治疗消息推送。
     */
    /* JADX WARN: Multi-variable type inference failed */
    @RequestMapping({"/his/toHis/message/curingInform"})
    public AjaxResult curingInform(HttpServletRequest request, @RequestBody OutpatientPay vo) {
        log.info("收到HIS 公众号住院押金不足消息推送接口 ip:{} key:{}", IpUtils.getIpAddr(request), vo == null ? null : vo.getKey());
        if (!IpUtils.internalIp(IpUtils.getIpAddr(request))) {
            return AjaxResult.error("非法请求~");
        }
        if (vo == null || StringUtils.isBlank(vo.getKey()) || vo.getPatientCardNo() == null) {
            return AjaxResult.error("消息推送参数非法~");
        }
        String patientCardNo = vo.getPatientCardNo();
        List<Patient> list = this.patientService.list(new LambdaQueryWrapper<Patient>().eq(Patient::getCardNo, patientCardNo));
        if (list.isEmpty()) {
            return AjaxResult.error("没找到此人绑定的公众号！");
        }
        list.forEach(item -> {
            User user = this.userService.getOne(new LambdaQueryWrapper<User>().eq(User::getId, item.getUserId()));
            WxMpTemplateMessage templateMessage = WxMpTemplateMessage.builder().toUser(user.getOpenid()).templateId(vo.getKey()).build();
            templateMessage.addData(new WxMpTemplateData("name", item.getName())).addData(new WxMpTemplateData("notes", vo.getDoctor()));
            try {
                this.wxMpService.getTemplateMsgService().sendTemplateMsg(templateMessage);
            } catch (WxErrorException e) {
                throw new RuntimeException(e);
            } catch (Exception ex) {
                log.error(":消息推送异常", ex);
            }
        });
        AjaxResult ajaxResult = AjaxResult.success("发送消息成功");
        return ajaxResult;
    }

    /**
     * 接收HIS公众号排队叫号消息推送。
     */
    /* JADX WARN: Multi-variable type inference failed */
    @RequestMapping({"/his/toHis/message/lineupInform"})
    public AjaxResult lineupInform(HttpServletRequest request, @RequestBody LineUpVo vo) {
        log.info("收到HIS 公众号排队叫号消息推送请求 ip:{} key:{} queueNumber:{}", IpUtils.getIpAddr(request), vo == null ? null : vo.getKey(), vo == null ? null : vo.getQueueNumber());
        if (!IpUtils.internalIp(IpUtils.getIpAddr(request))) {
            return AjaxResult.error("非法请求~");
        }
        if (vo == null || StringUtils.isBlank(vo.getKey()) || vo.getPatientCardNo() == null) {
            return AjaxResult.error("消息推送参数非法~");
        }
        String patientCardNo = vo.getPatientCardNo();
        List<Patient> list = this.patientService.list(new LambdaQueryWrapper<Patient>().eq(Patient::getCardNo, patientCardNo));
        if (list.isEmpty()) {
            return AjaxResult.error("没找到此人绑定的公众号！");
        }
        list.forEach(item -> {
            User user = this.userService.getOne(new LambdaQueryWrapper<User>().eq(User::getId, item.getUserId()));
            WxMpTemplateMessage templateMessage = WxMpTemplateMessage.builder().toUser(user.getOpenid()).templateId(vo.getKey()).build();
            templateMessage.addData(new WxMpTemplateData("thing2", item.getName())).addData(new WxMpTemplateData("thing4", vo.getConsultingRoom())).addData(new WxMpTemplateData("character_string3", vo.getQueueNumber())).addData(new WxMpTemplateData("thing9", vo.getDeptName())).addData(new WxMpTemplateData("thing6", vo.getDoctor()));
            try {
                this.wxMpService.getTemplateMsgService().sendTemplateMsg(templateMessage);
            } catch (WxErrorException e) {
                throw new RuntimeException(e);
            } catch (Exception ex) {
                log.error(":消息推送异常", ex);
            }
        });
        AjaxResult ajaxResult = AjaxResult.success("发送消息成功");
        return ajaxResult;
    }
}
