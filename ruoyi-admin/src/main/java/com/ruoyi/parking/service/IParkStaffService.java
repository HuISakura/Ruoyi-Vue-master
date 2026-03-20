package com.ruoyi.parking.service;

import java.util.List;
import com.ruoyi.parking.domain.ParkStaff;

/**
 * 停车场员工Service接口
 * 
 * @author ruoyi
 * @date 2026-03-19
 */
public interface IParkStaffService 
{
    /**
     * 查询停车场员工
     * 
     * @param staffId 停车场员工主键
     * @return 停车场员工
     */
    public ParkStaff selectParkStaffByStaffId(Long staffId);

    /**
     * 查询停车场员工列表
     * 
     * @param parkStaff 停车场员工
     * @return 停车场员工集合
     */
    public List<ParkStaff> selectParkStaffList(ParkStaff parkStaff);

    /**
     * 新增停车场员工
     * 
     * @param parkStaff 停车场员工
     * @return 结果
     */
    public int insertParkStaff(ParkStaff parkStaff);

    /**
     * 修改停车场员工
     * 
     * @param parkStaff 停车场员工
     * @return 结果
     */
    public int updateParkStaff(ParkStaff parkStaff);

    /**
     * 批量删除停车场员工
     * 
     * @param staffIds 需要删除的停车场员工主键集合
     * @return 结果
     */
    public int deleteParkStaffByStaffIds(Long[] staffIds);

    /**
     * 删除停车场员工信息
     * 
     * @param staffId 停车场员工主键
     * @return 结果
     */
    public int deleteParkStaffByStaffId(Long staffId);
}
