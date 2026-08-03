package com.hospital.server.component;

import com.hospital.server.model.SysDictData;
import com.hospital.server.utils.DictUtils;
import me.chanjar.weixin.common.error.WxErrorException;
import me.chanjar.weixin.mp.api.WxMpService;
import me.chanjar.weixin.mp.bean.template.WxMpTemplateData;
import me.chanjar.weixin.mp.bean.template.WxMpTemplateMessage;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import java.util.ArrayList;
import java.util.List;

/**
 * 微信模板消息组件。
 * <p>仅负责模板消息发送；日志中不得输出 openid、模板数据、access token 或 URL 查询参数。</p>
 */
@Component
public class WeChatMessage {

    @Autowired(required = false)
    private WxMpService wxMpService;

    /**
     * 根据字典 key 获取模板消息配置。
     */
    private String getTemplateMessageId(String key) {
        DictUtils.getDictCache(key);
        new SysDictData();
        return null;
    }

    /**
     * 发送支付成功模板消息。
     */
    private void sendWxMpPaidPayMessage(String openId) {
        new ArrayList();
        new WxMpTemplateData();
    }

    /**
     * 发送微信模板消息。
     *
     * @param templateId 模板ID
     * @param openId 接收用户的 openid
     * @param url 跳转链接
     * @param data 模板数据
     * @return 微信消息发送结果
     * @throws WxErrorException 微信接口异常
     */
    public String sendMpTemplateMessage(String templateId, String openId, String url, List<WxMpTemplateData> data) throws WxErrorException {
        WxMpTemplateMessage templateMessage = new WxMpTemplateMessage();
        templateMessage.setTemplateId(templateId);
        templateMessage.setToUser(openId);
        templateMessage.setUrl(url);
        templateMessage.setData(data);
        return this.wxMpService.getTemplateMsgService().sendTemplateMsg(templateMessage);
    }
}
