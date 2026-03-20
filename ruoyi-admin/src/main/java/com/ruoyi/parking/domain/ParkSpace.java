package com.ruoyi.parking.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 车位管理对象 park_space
 * 
 * @author ruoyi
 * @date 2026-03-16
 */
public class ParkSpace extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 车位ID */
    private Long spaceId;

    /** 所属区域ID */
    @Excel(name = "所属区域ID")
    private Long areaId;

    /** 车位编号(如A-001) */
    @Excel(name = "车位编号(如A-001)")
    private String spaceNo;

    /** 车位类型（0普通 1新能源 2子母车位） */
    @Excel(name = "车位类型", readConverterExp = "0=普通,1=新能源,2=子母车位")
    private String spaceType;

    /** 车位状态（0空闲 1占用 2维护） */
    @Excel(name = "车位状态", readConverterExp = "0=空闲,1=占用,2=维护")
    private String spaceStatus;

    /** 删除标志（0代表存在 2代表删除） */
    private String delFlag;

    public void setSpaceId(Long spaceId) 
    {
        this.spaceId = spaceId;
    }

    public Long getSpaceId() 
    {
        return spaceId;
    }

    public void setAreaId(Long areaId) 
    {
        this.areaId = areaId;
    }

    public Long getAreaId() 
    {
        return areaId;
    }

    public void setSpaceNo(String spaceNo) 
    {
        this.spaceNo = spaceNo;
    }

    public String getSpaceNo() 
    {
        return spaceNo;
    }

    public void setSpaceType(String spaceType) 
    {
        this.spaceType = spaceType;
    }

    public String getSpaceType() 
    {
        return spaceType;
    }

    public void setSpaceStatus(String spaceStatus) 
    {
        this.spaceStatus = spaceStatus;
    }

    public String getSpaceStatus() 
    {
        return spaceStatus;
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
            .append("spaceId", getSpaceId())
            .append("areaId", getAreaId())
            .append("spaceNo", getSpaceNo())
            .append("spaceType", getSpaceType())
            .append("spaceStatus", getSpaceStatus())
            .append("delFlag", getDelFlag())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("updateBy", getUpdateBy())
            .append("updateTime", getUpdateTime())
            .append("remark", getRemark())
            .toString();
    }
}
