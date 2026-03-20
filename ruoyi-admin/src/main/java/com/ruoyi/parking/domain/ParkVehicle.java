package com.ruoyi.parking.domain;

import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 车辆管理对象 park_vehicle
 * 
 * @author ruoyi
 * @date 2026-03-16
 */
public class ParkVehicle extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 车辆ID */
    private Long vehicleId;

    /** 车牌号码 */
    @Excel(name = "车牌号码")
    private String licensePlate;

    /** 车主姓名 */
    @Excel(name = "车主姓名")
    private String ownerName;

    /** 车主手机号 */
    @Excel(name = "车主手机号")
    private String ownerPhone;

    /** 车辆类型（0临时车 1月租车 2免费车） */
    @Excel(name = "车辆类型", readConverterExp = "0=临时车,1=月租车,2=免费车")
    private String vehicleType;

    /** 月租有效起期 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "月租有效起期", width = 30, dateFormat = "yyyy-MM-dd")
    private Date validStartTime;

    /** 月租有效止期 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "月租有效止期", width = 30, dateFormat = "yyyy-MM-dd")
    private Date validEndTime;

    /** 删除标志（0代表存在 2代表删除） */
    private String delFlag;

    public void setVehicleId(Long vehicleId) 
    {
        this.vehicleId = vehicleId;
    }

    public Long getVehicleId() 
    {
        return vehicleId;
    }

    public void setLicensePlate(String licensePlate) 
    {
        this.licensePlate = licensePlate;
    }

    public String getLicensePlate() 
    {
        return licensePlate;
    }

    public void setOwnerName(String ownerName) 
    {
        this.ownerName = ownerName;
    }

    public String getOwnerName() 
    {
        return ownerName;
    }

    public void setOwnerPhone(String ownerPhone) 
    {
        this.ownerPhone = ownerPhone;
    }

    public String getOwnerPhone() 
    {
        return ownerPhone;
    }

    public void setVehicleType(String vehicleType) 
    {
        this.vehicleType = vehicleType;
    }

    public String getVehicleType() 
    {
        return vehicleType;
    }

    public void setValidStartTime(Date validStartTime) 
    {
        this.validStartTime = validStartTime;
    }

    public Date getValidStartTime() 
    {
        return validStartTime;
    }

    public void setValidEndTime(Date validEndTime) 
    {
        this.validEndTime = validEndTime;
    }

    public Date getValidEndTime() 
    {
        return validEndTime;
    }

    public void setDelFlag(String delFlag) 
    {
        this.delFlag = delFlag;
    }

    public String getDelFlag() 
    {
        return delFlag;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("vehicleId", getVehicleId())
            .append("licensePlate", getLicensePlate())
            .append("ownerName", getOwnerName())
            .append("ownerPhone", getOwnerPhone())
            .append("vehicleType", getVehicleType())
            .append("validStartTime", getValidStartTime())
            .append("validEndTime", getValidEndTime())
            .append("delFlag", getDelFlag())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("updateBy", getUpdateBy())
            .append("updateTime", getUpdateTime())
            .append("remark", getRemark())
            .toString();
    }
}
