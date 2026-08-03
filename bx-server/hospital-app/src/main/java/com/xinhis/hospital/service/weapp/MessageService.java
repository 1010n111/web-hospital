package com.xinhis.hospital.service.weapp;

import cn.hutool.core.date.DateUtil;
import cn.hutool.core.util.StrUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.xinhis.hospital.core.Assert;
import com.xinhis.hospital.core.PaginationResult;
import com.xinhis.hospital.mapper.MessageMapper;
import com.xinhis.hospital.model.*;
import com.xinhis.hospital.model.vo.SendMessageVO;
import com.xinhis.hospital.service.aliapp.AliService;
import me.chanjar.weixin.common.error.WxErrorException;
import me.chanjar.weixin.mp.api.WxMpService;
import me.chanjar.weixin.mp.bean.template.WxMpTemplateData;
import me.chanjar.weixin.mp.bean.template.WxMpTemplateMessage;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import javax.annotation.Resource;
import java.util.Date;
import java.util.List;
import java.util.Map;
import java.util.Objects;

@Service
public class MessageService extends ServiceImpl<MessageMapper, Message> {
    static final String CANCEL = "ciL63fbhkOAHxKxqyKviB0rKS_RuOcvTaHYfPpp5izM";
    static final String SUBSCRIBE = "1sx06m_hXMwmOX9wQPbKY3K9aeHm_5KAa8XTGha_hKU";
    private static final Logger log = LoggerFactory.getLogger(MessageService.class);
    @Resource
    private PatientService patientService;
    @Resource
    private PayRecordService payRecordService;
    @Resource
    private AliService aliSerice;
    @Resource
    private UserService userService;
    @Resource
    private WxMpService wxMpService;
    @Resource
    private DepartmentService departmentService;

    /* JADX WARN: Multi-variable type inference failed */
    public PaginationResult<Message> list(Integer userId, Integer pageIndex, Integer type) {
        Assert.notNull(userId, "用户ID参数不能为空");
        if (Objects.isNull(type)) {
            type = 1;
        }
        LambdaQueryWrapper<Message> query = new LambdaQueryWrapper<Message>()
                .eq(Message::getUserId, userId).eq(Message::getType, type).orderByDesc(Message::getTime);
        Page<Message> page = (Page) this.baseMapper.selectPage(new Page(pageIndex.intValue(), 10), query);
        return PaginationResult.newInstance(Long.valueOf(page.getTotal()), page.getRecords(), pageIndex, 10);
    }

    @Transactional(rollbackFor = Exception.class)
    public Message detail(Integer id) {
        Assert.notNull(id, "消息ID参数不能为空");
        Message message = this.baseMapper.selectById(id);
        if (Objects.nonNull(message) && message.getStatus() == 0) {
            Message updateMessage = new Message();
            updateMessage.setId(id);
            updateMessage.setStatus(1);
            saveOrUpdate(updateMessage);
        }
        return message;
    }

    /**
     * 保存预约挂号成功站内消息，并按来源发送小程序模板通知。
     */
    public void registerMsg(PayRecord payRecord, RegisterRecord registerRecord) {
        String content = StrUtil.format("就诊人:{}已成功预约挂号{}的{}医生，就诊时间为{}。请患者按时就诊。", registerRecord.getPatientName(), registerRecord.getDeptName(), registerRecord.getDoctorName(), DateUtil.format(registerRecord.getVisitDate(), "yyyy-MM-dd"));
        log.info("准备保存预约挂号成功通知，userId:{}，registerRecordId:{}，payRecordId:{}", registerRecord.getUserId(), registerRecord.getId(), payRecord == null ? null : payRecord.getId());
        saveTradeMsg(registerRecord.getUserId(), "预约挂号成功通知", content);
        saveTemplateMsg(registerRecord);
        if (registerRecord.getSource().intValue() == 5) {
            log.info("准备发送支付宝预约挂号通知，userId:{}，registerRecordId:{}", registerRecord.getUserId(), registerRecord.getId());
            User user = this.userService.getById(registerRecord.getUserId());
            String sessionKey = this.userService.getSessionKey("aliapp", registerRecord.getUserId());
            this.aliSerice.sendRegisterMessage(payRecord, registerRecord, user.getOpenid(), sessionKey, "MERCHANT_PREORDER_SUCCESS");
        }
    }

    /**
     * 保存取消挂号站内消息，并按来源发送取消模板通知。
     */
    public void cancelRegisterMsg(PayRecord payRecord, RegisterRecord registerRecord) {
        if (registerRecord == null) {
            return;
        }
        log.info("准备保存取消挂号通知，userId:{}，registerRecordId:{}，payRecordId:{}", registerRecord.getUserId(), registerRecord.getId(), payRecord == null ? null : payRecord.getId());
        String content = StrUtil.format("就诊人:{}已成功取消了{}的{}医生的预约挂号，原就诊时间为{}。", registerRecord.getPatientName(), registerRecord.getDeptName(), registerRecord.getDoctorName(), DateUtil.format(registerRecord.getVisitDate(), "yyyy-MM-dd"));
        saveTradeMsg(registerRecord.getUserId(), "取消预约挂号成功通知", content);
        outTemplateMsg(registerRecord);
        if (registerRecord.getSource().intValue() == 5) {
            log.info("准备发送支付宝取消挂号通知，userId:{}，registerRecordId:{}", registerRecord.getUserId(), registerRecord.getId());
            User user = this.userService.getById(registerRecord.getUserId());
            String sessionKey = this.userService.getSessionKey("aliapp", registerRecord.getUserId());
            this.aliSerice.sendRegisterMessage(payRecord, registerRecord, user.getOpenid(), sessionKey, "MERCHANT_CLOSED");
        }
    }

    public void opPayMsg(OutpatientRecord outpatientPayRecord) {
        Patient patient = this.patientService.getById(outpatientPayRecord.getPatientId());
        String content = String.format("就诊人:%s已成功缴纳门诊费用%s元，缴费时间为%s。", patient.getName(), outpatientPayRecord.getPayAmount().toString(), DateUtil.format(outpatientPayRecord.getPayTime(), "yyyy-MM-dd HH:mm:ss"));
        saveTradeMsg(outpatientPayRecord.getUserId(), "门诊缴费成功通知", content);
    }

    public void hosPayMsg(InpatientRecord inpatientRecord) {
        Patient patient = this.patientService.getById(inpatientRecord.getPatientId());
        String content = String.format("就诊人:%s已成功缴纳住院费用%s元，缴费时间为%s。", patient.getName(), inpatientRecord.getPayAmount().toString(), DateUtil.format(inpatientRecord.getPayTime(), "yyyy-MM-dd HH:mm:ss"));
        saveTradeMsg(inpatientRecord.getUserId(), "住院缴费成功通知", content);
    }

    public void refundPayMsg(RefundRecord refundRecord) {
        PayRecord payRecord = this.payRecordService.getById(refundRecord.getPayRecordId());
        Patient patient = this.patientService.getById(payRecord.getPatientId());
        String content = String.format("就诊人:%s已成功退还费用%s元，退费时间为%s。", patient.getName(), refundRecord.getRefundAmount().toString(), DateUtil.format(refundRecord.getRefundTime(), "yyyy-MM-dd HH:mm:ss"));
        saveTradeMsg(payRecord.getUserId(), "退费成功通知", content);
    }

    public Boolean sendTemplateMessage(SendMessageVO requestParam) {
        Assert.notNull(requestParam, "消息入参数不能为空");
        String key = requestParam.getKey();
        Assert.notNull(key, "消息key不能为空");
        String patientCardNo = requestParam.getPatientCardNo();
        Assert.notNull(patientCardNo, "消息patientCardNo不能为空");
        Map<String, Object> params = requestParam.getParams();
        Assert.notNull(patientCardNo, "消息信息体params不能为空");
        log.info("发送模板消息参数校验完成，key:{}，参数数量:{}", key, params == null ? 0 : params.size());
        return true;
    }

    public void saveTradeMsg(Integer userId, String title, String content) {
        Message msg = new Message();
        msg.setUserId(userId);
        msg.setType(2);
        msg.setTitle(title);
        msg.setContent(content);
        msg.setTime(new Date());
        msg.setStatus(0);
        msg.setCreateBy("system");
        msg.setCreateTime(new Date());
        save(msg);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void saveTemplateMsg(RegisterRecord registerRecord) {
        if (registerRecord != null) {
            List<Patient> list = this.patientService.list(new LambdaQueryWrapper<Patient>().eq(Patient::getId, registerRecord.getPatientId()));
            Department byId = this.departmentService.getById(registerRecord.getDeptId());
            if (Objects.nonNull(byId) || StrUtil.isNotBlank(byId.getPosition())) {
                byId.getPosition();
            }
            if (!list.isEmpty()) {
                list.forEach(item -> {
                    User user = this.userService.getOne(new LambdaQueryWrapper<User>().eq(User::getId, item.getUserId()));
                    WxMpTemplateMessage templateMessage = WxMpTemplateMessage.builder().toUser(user.getOpenid()).templateId(SUBSCRIBE).build();
                    String visitDate = DateUtil.format(registerRecord.getVisitDate(), "yyyy-MM-dd");
                    DateUtil.format(registerRecord.getBeginTime(), "HH:mm");
                    DateUtil.format(registerRecord.getEndTime(), "HH:mm");
                    templateMessage.addData(new WxMpTemplateData("phrase1", registerRecord.getPatientName())).addData(new WxMpTemplateData("thing6", "大连渤海医院")).addData(new WxMpTemplateData("thing3", registerRecord.getDeptName())).addData(new WxMpTemplateData("phrase4", registerRecord.getDoctorName())).addData(new WxMpTemplateData("time5", visitDate));
                    String s = null;
                    try {
                        s = this.wxMpService.getTemplateMsgService().sendTemplateMsg(templateMessage);
                    } catch (Exception e) {
                        log.error("预约挂号微信模板消息推送异常，userId:{}，registerRecordId:{}", registerRecord.getUserId(), registerRecord.getId(), e);
                    }
                });
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void outTemplateMsg(RegisterRecord registerRecord) {
        if (registerRecord != null) {
            List<Patient> list = this.patientService.list(new LambdaQueryWrapper<Patient>().eq(Patient::getId, registerRecord.getPatientId()));
            if (!list.isEmpty()) {
                list.forEach(item -> {
                    User user = this.userService.getOne(new LambdaQueryWrapper<User>().eq(User::getId, item.getUserId()));
                    WxMpTemplateMessage templateMessage = WxMpTemplateMessage.builder().toUser(user.getOpenid()).templateId(CANCEL).build();
                    String visitDate = DateUtil.format(registerRecord.getVisitDate(), "yyyy-MM-dd");
                    DateUtil.format(registerRecord.getBeginTime(), "HH:mm");
                    DateUtil.format(registerRecord.getEndTime(), "HH:mm");
                    templateMessage.addData(new WxMpTemplateData("thing7", registerRecord.getPatientName())).addData(new WxMpTemplateData("thing4", registerRecord.getDeptName())).addData(new WxMpTemplateData("thing6", registerRecord.getDoctorName())).addData(new WxMpTemplateData("time2", visitDate)).addData(new WxMpTemplateData("time9", DateUtil.format(new Date(), "yyyy-MM-dd HH:mm:ss")));
                    try {
                        this.wxMpService.getTemplateMsgService().sendTemplateMsg(templateMessage);
                    } catch (WxErrorException e) {
                        log.error("取消挂号微信模板消息推送异常，userId:{}，registerRecordId:{}，errorCode:{}", registerRecord.getUserId(), registerRecord.getId(), e.getError() == null ? null : e.getError().getErrorCode(), e);
                    } catch (Exception ex) {
                        log.error("取消挂号微信模板消息推送异常，userId:{}，registerRecordId:{}", registerRecord.getUserId(), registerRecord.getId(), ex);
                    }
                });
            }
        }
    }
}
