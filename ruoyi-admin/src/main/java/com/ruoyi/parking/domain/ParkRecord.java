package com.ruoyi.parking.domain;

import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 进出记录对象 park_record
 * 
 * @author ruoyi
 * @date 2026-03-16
 */
public class ParkRecord extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 记录ID */
    private Long recordId;

    /** 车牌号码 */
    @Excel(name = "车牌号码")
    private String licensePlate;

    /** 入场时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "入场时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date entryTime;

    /** 入场抓拍图片 */
    @Excel(name = "入场抓拍图片")
    private String entryImage;

    /** 出场时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "出场时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date exitTime;

    /** 出场抓拍图片 */
    @Excel(name = "出场抓拍图片")
    private String exitImage;

    /** 状态（0场内 1已出场） */
    @Excel(name = "状态", readConverterExp = "0=场内,1=已出场")
    private String recordStatus;

    public void setRecordId(Long recordId) 
    {
        this.recordId = recordId;
    }

    public Long getRecordId() 
    {
        return recordId;
    }

    public void setLicensePlate(String licensePlate) 
    {
        this.licensePlate = licensePlate;
    }

    public String getLicensePlate() 
    {
        return licensePlate;
    }

    public void setEntryTime(Date entryTime) 
    {
        this.entryTime = entryTime;
    }

    public Date getEntryTime() 
    {
        return entryTime;
    }

    public void setEntryImage(String entryImage) 
    {
        this.entryImage = entryImage;
    }

    public String getEntryImage() 
    {
        return entryImage;
    }

    public void setExitTime(Date exitTime) 
    {
        this.exitTime = exitTime;
    }

    public Date getExitTime() 
    {
        return exitTime;
    }

    public void setExitImage(String exitImage) 
    {
        this.exitImage = exitImage;
    }

    public String getExitImage() 
    {
        return exitImage;
    }

    public void setRecordStatus(String recordStatus) 
    {
        this.recordStatus = recordStatus;
    }

    public String getRecordStatus() 
    {
        return recordStatus;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("recordId", getRecordId())
            .append("licensePlate", getLicensePlate())
            .append("entryTime", getEntryTime())
            .append("entryImage", getEntryImage())
            .append("exitTime", getExitTime())
            .append("exitImage", getExitImage())
            .append("recordStatus", getRecordStatus())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("updateBy", getUpdateBy())
            .append("updateTime", getUpdateTime())
            .append("remark", getRemark())
            .toString();
    }
}
