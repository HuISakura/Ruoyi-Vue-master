package com.ruoyi.parking.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 黑白名单对象 park_roster
 * 
 * @author ruoyi
 * @date 2026-03-19
 */
public class ParkRoster extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 主键ID */
    private Long rosterId;

    /** 车牌号 */
    @Excel(name = "车牌号")
    private String plateNumber;

    /** 名单类型（1白名单 2黑名单） */
    @Excel(name = "名单类型", readConverterExp = "1=白名单,2=黑名单")
    private String rosterType;

    /** 加入原因(如:恶意逃单, 内部公车) */
    @Excel(name = "加入原因(如:恶意逃单, 内部公车)")
    private String reason;

    /** 状态（0启用 1禁用） */
    @Excel(name = "状态", readConverterExp = "0=启用,1=禁用")
    private String status;

    public void setRosterId(Long rosterId) 
    {
        this.rosterId = rosterId;
    }

    public Long getRosterId() 
    {
        return rosterId;
    }

    public void setPlateNumber(String plateNumber) 
    {
        this.plateNumber = plateNumber;
    }

    public String getPlateNumber() 
    {
        return plateNumber;
    }

    public void setRosterType(String rosterType) 
    {
        this.rosterType = rosterType;
    }

    public String getRosterType() 
    {
        return rosterType;
    }

    public void setReason(String reason) 
    {
        this.reason = reason;
    }

    public String getReason() 
    {
        return reason;
    }

    public void setStatus(String status) 
    {
        this.status = status;
    }

    public String getStatus() 
    {
        return status;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("rosterId", getRosterId())
            .append("plateNumber", getPlateNumber())
            .append("rosterType", getRosterType())
            .append("reason", getReason())
            .append("status", getStatus())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("updateBy", getUpdateBy())
            .append("updateTime", getUpdateTime())
            .append("remark", getRemark())
            .toString();
    }
}
