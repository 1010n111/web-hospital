package com.xinhis.hospital.constant;

/**
 * 用户来源类型。
 */
public enum UserSourceType {
    /** 微信公众号。 */
    WxOfficialAccounts(1, "微信公众号"),
    /** 微信小程序。 */
    WxMinApp(2, "微信小程序"),
    /** 支付宝小程序。 */
    AlipayMinApp(3, "支付宝小程序"),
    /** 手机端 H5。 */
    MobileH5(4, "手机端H5"),
    /** 手机 App。 */
    App(5, "手机App"),
    /** 电脑端。 */
    PC(6, "电脑端"),
    /** HIS 系统。 */
    HIS(7, "His系统");

    /** 来源编号。 */
    private int sourceId;
    /** 来源名称。 */
    private String sourceName;

    UserSourceType(int id, String name) {
        this.sourceName = name;
        this.sourceId = id;
    }

    /**
     * 获取来源编号。
     *
     * @return 来源编号
     */
    public int getSourceId() {
        return this.sourceId;
    }

    /**
     * 设置来源编号。
     *
     * @param id 来源编号
     */
    public void setSourceId(int id) {
        this.sourceId = id;
    }

    /**
     * 获取来源名称。
     *
     * @return 来源名称
     */
    public String getSourceName() {
        return this.sourceName;
    }

    /**
     * 设置来源名称。
     *
     * @param name 来源名称
     */
    public void setSourceName(String name) {
        this.sourceName = name;
    }
}
