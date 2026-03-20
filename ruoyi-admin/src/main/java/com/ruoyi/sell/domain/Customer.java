package com.ruoyi.sell.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 客户基础信息对象 customer
 * 
 * @author ruoyi
 * @date 2026-03-16
 */
public class Customer extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 客户唯一ID（主键） */
    private String customerId;

    /** 客户姓名 */
    @Excel(name = "客户姓名")
    private String customerName;

    /** 客户手机号（唯一） */
    @Excel(name = "客户手机号", readConverterExp = "唯=一")
    private String phone;

    /** 性别：1-男，2-女，0-未知 */
    @Excel(name = "性别：1-男，2-女，0-未知")
    private Long gender;

    /** 身份证号 */
    @Excel(name = "身份证号")
    private String idCard;

    /** 客户常住地址 */
    @Excel(name = "客户常住地址")
    private String address;

    /** 意向车型（关联car_model表的车型名称） */
    @Excel(name = "意向车型", readConverterExp = "关=联car_model表的车型名称")
    private String intentionCarModel;

    /** 客户来源：自然进店/抖音/老客户介绍/电话营销 */
    @Excel(name = "客户来源：自然进店/抖音/老客户介绍/电话营销")
    private String customerSource;

    public void setCustomerId(String customerId) 
    {
        this.customerId = customerId;
    }

    public String getCustomerId() 
    {
        return customerId;
    }

    public void setCustomerName(String customerName) 
    {
        this.customerName = customerName;
    }

    public String getCustomerName() 
    {
        return customerName;
    }

    public void setPhone(String phone) 
    {
        this.phone = phone;
    }

    public String getPhone() 
    {
        return phone;
    }

    public void setGender(Long gender) 
    {
        this.gender = gender;
    }

    public Long getGender() 
    {
        return gender;
    }

    public void setIdCard(String idCard) 
    {
        this.idCard = idCard;
    }

    public String getIdCard() 
    {
        return idCard;
    }

    public void setAddress(String address) 
    {
        this.address = address;
    }

    public String getAddress() 
    {
        return address;
    }

    public void setIntentionCarModel(String intentionCarModel) 
    {
        this.intentionCarModel = intentionCarModel;
    }

    public String getIntentionCarModel() 
    {
        return intentionCarModel;
    }

    public void setCustomerSource(String customerSource) 
    {
        this.customerSource = customerSource;
    }

    public String getCustomerSource() 
    {
        return customerSource;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("customerId", getCustomerId())
            .append("customerName", getCustomerName())
            .append("phone", getPhone())
            .append("gender", getGender())
            .append("idCard", getIdCard())
            .append("address", getAddress())
            .append("intentionCarModel", getIntentionCarModel())
            .append("customerSource", getCustomerSource())
            .append("createTime", getCreateTime())
            .append("updateTime", getUpdateTime())
            .toString();
    }
}
