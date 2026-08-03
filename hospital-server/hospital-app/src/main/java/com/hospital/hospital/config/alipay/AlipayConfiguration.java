package com.hospital.server.config.alipay;

import cn.hutool.core.util.StrUtil;
import com.alipay.api.AlipayClient;
import com.alipay.api.AlipayConstants;
import com.alipay.api.DefaultAlipayClient;
import com.alipay.easysdk.factory.Factory;
import com.alipay.easysdk.kernel.Config;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class AlipayConfiguration {

    private static final Logger log = LoggerFactory.getLogger(AlipayConfiguration.class);

    /** 支付宝小程序应用ID，用于创建支付宝客户端。 */
    @Value("${alipay.mini.appid}")
    private String appid;

    /** 商户应用私钥，仅用于接口签名，禁止打印日志。 */
    @Value("${alipay.mini.privateKey}")
    private String privateKey;

    /** 支付宝公钥，用于验签，禁止打印完整内容。 */
    @Value("${alipay.mini.alipayPublicKey}")
    private String alipayPublicKey;

    /** 支付宝开放平台网关地址。 */
    @Value("${alipay.mini.gateway}")
    private String gateway;

    /** 医院入驻支付宝平台的小程序应用ID。 */
    @Value("${alipay.mini.tenantAppId}")
    private String tenantAppId;

    /** 支付宝合作伙伴ID。 */
    @Value("${alipay.mini.pId}")
    private String pId;

    /** 支付回调域名，用于拼接支付宝异步通知地址。 */
    @Value("${alipay.mini.pay.callbackDomain}")
    private String callbackDomain;

    /** 医保支付机构应用ID。 */
    @Value("${alipay.mini.medical.pay.orgAppId}")
    private String orgAppId;

    /** 医保支付机构编码。 */
    @Value("${alipay.mini.medical.pay.orgCode}")
    private String orgCode;

    /** 医保支付机构渠道认证编码。 */
    @Value("${alipay.mini.medical.pay.orgChnlCrtfCode}")
    private String orgChnlCrtfCode;

    /** 医保支付机构名称。 */
    @Value("${alipay.mini.medical.pay.orgName}")
    private String orgName;

    /** 医保支付城市编码。 */
    @Value("${alipay.mini.medical.pay.paymentCityCode}")
    private String paymentCityCode;

    public String getAppid() {
        return this.appid;
    }

    public String getPrivateKey() {
        return this.privateKey;
    }

    public String getAlipayPublicKey() {
        return this.alipayPublicKey;
    }

    public String getGateway() {
        return this.gateway;
    }

    public String getTenantAppId() {
        return this.tenantAppId;
    }

    public String getPId() {
        return this.pId;
    }

    public String getCallbackDomain() {
        return this.callbackDomain;
    }

    public String getOrgAppId() {
        return this.orgAppId;
    }

    public String getOrgCode() {
        return this.orgCode;
    }

    public String getOrgChnlCrtfCode() {
        return this.orgChnlCrtfCode;
    }

    public String getOrgName() {
        return this.orgName;
    }

    public String getPaymentCityCode() {
        return this.paymentCityCode;
    }

    @Bean(name = {"alipayClient"})
    public AlipayClient alipayClient() {
        if (!StrUtil.isEmpty(this.appid)) {
            log.info("开始初始化支付宝客户端，appid:{}，gateway:{}", this.appid, this.gateway);
            Factory.setOptions(getOptions());
            AlipayClient alipayClient = new DefaultAlipayClient(this.gateway, this.appid, this.privateKey, AlipayConstants.FORMAT_JSON, "utf-8", this.alipayPublicKey, "RSA2");
            log.info("支付宝客户端初始化完成，appid:{}", this.appid);
            return alipayClient;
        }
        log.warn("支付宝客户端未初始化，alipay.mini.appid为空");
        return null;
    }

    private Config getOptions() {
        String protocol = this.gateway.split("://")[0];
        String gatewayHost = this.gateway.split("://")[1].split("/")[0];
        log.info("配置支付宝EasySDK参数，protocol:{}，gatewayHost:{}，appid:{}", protocol, gatewayHost, this.appid);
        Config config = new Config();
        config.protocol = protocol;
        config.gatewayHost = gatewayHost;
        config.signType = "RSA2";
        config.appId = this.appid;
        config.merchantPrivateKey = this.privateKey;
        config.alipayPublicKey = this.alipayPublicKey;
        return config;
    }
}
