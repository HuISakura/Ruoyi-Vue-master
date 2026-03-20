package com.ruoyi.parking.service;

import java.util.List;
import com.ruoyi.parking.domain.ParkSchedule;

/**
 * 员工排班Service接口
 * 
 * @author ruoyi
 * @date 2026-03-19
 */
public interface IParkScheduleService 
{
    /**
     * 查询员工排班
     * 
     * @param scheduleId 员工排班主键
     * @return 员工排班
     */
    public ParkSchedule selectParkScheduleByScheduleId(Long scheduleId);

    /**
     * 查询员工排班列表
     * 
     * @param parkSchedule 员工排班
     * @return 员工排班集合
     */
    public List<ParkSchedule> selectParkScheduleList(ParkSchedule parkSchedule);

    /**
     * 新增员工排班
     * 
     * @param parkSchedule 员工排班
     * @return 结果
     */
    public int insertParkSchedule(ParkSchedule parkSchedule);

    /**
     * 修改员工排班
     * 
     * @param parkSchedule 员工排班
     * @return 结果
     */
    public int updateParkSchedule(ParkSchedule parkSchedule);

    /**
     * 批量删除员工排班
     * 
     * @param scheduleIds 需要删除的员工排班主键集合
     * @return 结果
     */
    public int deleteParkScheduleByScheduleIds(Long[] scheduleIds);

    /**
     * 删除员工排班信息
     * 
     * @param scheduleId 员工排班主键
     * @return 结果
     */
    public int deleteParkScheduleByScheduleId(Long scheduleId);
}
