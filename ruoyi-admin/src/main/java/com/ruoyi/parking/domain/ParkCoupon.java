package com.ruoyi.parking.domain;

import java.math.BigDecimal;
import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 停车优惠券对象 park_coupon
 * 
 * @author ruoyi
 * @date 2026-03-19
 */
public class ParkCoupon extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 优惠券ID */
    private Long couponId;

    /** 发放目标车牌号 */
    @Excel(name = "发放目标车牌号")
    private String plateNumber;

    /** 类型（1金额减免 2时间减免 3全免） */
    @Excel(name = "类型", readConverterExp = "1=金额减免,2=时间减免,3=全免")
    private String couponType;

    /** 抵扣值(根据类型代表金额或小时数) */
    @Excel(name = "抵扣值(根据类型代表金额或小时数)")
    private BigDecimal deductValue;

    /** 使用状态（0未使用 1已使用 2已过期） */
    @Excel(name = "使用状态", readConverterExp = "0=未使用,1=已使用,2=已过期")
    private String isUsed;

    /** 有效期至 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "有效期至", width = 30, dateFormat = "yyyy-MM-dd")
    private Date validEndTime;

    /** 使用/核销时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "使用/核销时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date usedTime;

    /** 核销关联的停车订单ID */
    @Excel(name = "核销关联的停车订单ID")
    private Long orderId;

    public void setCouponId(Long couponId) 
    {
        this.couponId = couponId;
    }

    public Long getCouponId() 
    {
        return couponId;
    }

    public void setPlateNumber(String plateNumber) 
    {
        this.plateNumber = plateNumber;
    }

    public String getPlateNumber() 
    {
        return plateNumber;
    }

    public void setCouponType(String couponType) 
    {
        this.couponType = couponType;
    }

    public String getCouponType() 
    {
        return couponType;
    }

    public void setDeductValue(BigDecimal deductValue) 
    {
        this.deductValue = deductValue;
    }

    public BigDecimal getDeductValue() 
    {
        return deductValue;
    }

    public void setIsUsed(String isUsed) 
    {
        this.isUsed = isUsed;
    }

    public String getIsUsed() 
    {
        return isUsed;
    }

    public void setValidEndTime(Date validEndTime) 
    {
        this.validEndTime = validEndTime;
    }

    public Date getValidEndTime() 
    {
        return validEndTime;
    }

    public void setUsedTime(Date usedTime) 
    {
        this.usedTime = usedTime;
    }

    public Date getUsedTime() 
    {
        return usedTime;
    }

    public void setOrderId(Long orderId) 
    {
        this.orderId = orderId;
    }

    public Long getOrderId() 
    {
        return orderId;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("couponId", getCouponId())
            .append("plateNumber", getPlateNumber())
            .append("couponType", getCouponType())
            .append("deductValue", getDeductValue())
            .append("isUsed", getIsUsed())
            .append("validEndTime", getValidEndTime())
            .append("usedTime", getUsedTime())
            .append("orderId", getOrderId())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("remark", getRemark())
            .toString();
    }
}
