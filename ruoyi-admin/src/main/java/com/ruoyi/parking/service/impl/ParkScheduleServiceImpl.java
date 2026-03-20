package com.ruoyi.parking.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.parking.mapper.ParkScheduleMapper;
import com.ruoyi.parking.domain.ParkSchedule;
import com.ruoyi.parking.service.IParkScheduleService;

/**
 * 员工排班Service业务层处理
 * 
 * @author ruoyi
 * @date 2026-03-19
 */
@Service
public class ParkScheduleServiceImpl implements IParkScheduleService 
{
    @Autowired
    private ParkScheduleMapper parkScheduleMapper;

    /**
     * 查询员工排班
     * 
     * @param scheduleId 员工排班主键
     * @return 员工排班
     */
    @Override
    public ParkSchedule selectParkScheduleByScheduleId(Long scheduleId)
    {
        return parkScheduleMapper.selectParkScheduleByScheduleId(scheduleId);
    }

    /**
     * 查询员工排班列表
     * 
     * @param parkSchedule 员工排班
     * @return 员工排班
     */
    @Override
    public List<ParkSchedule> selectParkScheduleList(ParkSchedule parkSchedule)
    {
        return parkScheduleMapper.selectParkScheduleList(parkSchedule);
    }

    /**
     * 新增员工排班
     * 
     * @param parkSchedule 员工排班
     * @return 结果
     */
    @Override
    public int insertParkSchedule(ParkSchedule parkSchedule)
    {
        parkSchedule.setCreateTime(DateUtils.getNowDate());
        return parkScheduleMapper.insertParkSchedule(parkSchedule);
    }

    /**
     * 修改员工排班
     * 
     * @param parkSchedule 员工排班
     * @return 结果
     */
    @Override
    public int updateParkSchedule(ParkSchedule parkSchedule)
    {
        parkSchedule.setUpdateTime(DateUtils.getNowDate());
        return parkScheduleMapper.updateParkSchedule(parkSchedule);
    }

    /**
     * 批量删除员工排班
     * 
     * @param scheduleIds 需要删除的员工排班主键
     * @return 结果
     */
    @Override
    public int deleteParkScheduleByScheduleIds(Long[] scheduleIds)
    {
        return parkScheduleMapper.deleteParkScheduleByScheduleIds(scheduleIds);
    }

    /**
     * 删除员工排班信息
     * 
     * @param scheduleId 员工排班主键
     * @return 结果
     */
    @Override
    public int deleteParkScheduleByScheduleId(Long scheduleId)
    {
        return parkScheduleMapper.deleteParkScheduleByScheduleId(scheduleId);
    }
}
