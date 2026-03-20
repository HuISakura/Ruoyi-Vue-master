package com.ruoyi.parking.domain;

import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 客户与车辆绑定关系对象 park_customer_vehicle
 * 
 * @author ruoyi
 * @date 2026-03-19
 */
public class ParkCustomerVehicle extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 主键ID */
    private Long bindId;

    /** 关联客户ID */
    @Excel(name = "关联客户ID")
    private Long customerId;

    /** 绑定的车牌号 */
    @Excel(name = "绑定的车牌号")
    private String plateNumber;

    /** 绑定时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "绑定时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date bindTime;

    /** 是否默认车辆（0否 1是） */
    @Excel(name = "是否默认车辆", readConverterExp = "0=否,1=是")
    private String isDefault;

    public void setBindId(Long bindId) 
    {
        this.bindId = bindId;
    }

    public Long getBindId() 
    {
        return bindId;
    }

    public void setCustomerId(Long customerId) 
    {
        this.customerId = customerId;
    }

    public Long getCustomerId() 
    {
        return customerId;
    }

    public void setPlateNumber(String plateNumber) 
    {
        this.plateNumber = plateNumber;
    }

    public String getPlateNumber() 
    {
        return plateNumber;
    }

    public void setBindTime(Date bindTime) 
    {
        this.bindTime = bindTime;
    }

    public Date getBindTime() 
    {
        return bindTime;
    }

    public void setIsDefault(String isDefault) 
    {
        this.isDefault = isDefault;
    }

    public String getIsDefault() 
    {
        return isDefault;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("bindId", getBindId())
            .append("customerId", getCustomerId())
            .append("plateNumber", getPlateNumber())
            .append("bindTime", getBindTime())
            .append("isDefault", getIsDefault())
            .toString();
    }
}
