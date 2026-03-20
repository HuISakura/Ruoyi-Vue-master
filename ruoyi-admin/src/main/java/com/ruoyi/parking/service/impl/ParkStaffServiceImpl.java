package com.ruoyi.parking.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.parking.mapper.ParkStaffMapper;
import com.ruoyi.parking.domain.ParkStaff;
import com.ruoyi.parking.service.IParkStaffService;

/**
 * 停车场员工Service业务层处理
 * 
 * @author ruoyi
 * @date 2026-03-19
 */
@Service
public class ParkStaffServiceImpl implements IParkStaffService 
{
    @Autowired
    private ParkStaffMapper parkStaffMapper;

    /**
     * 查询停车场员工
     * 
     * @param staffId 停车场员工主键
     * @return 停车场员工
     */
    @Override
    public ParkStaff selectParkStaffByStaffId(Long staffId)
    {
        return parkStaffMapper.selectParkStaffByStaffId(staffId);
    }

    /**
     * 查询停车场员工列表
     * 
     * @param parkStaff 停车场员工
     * @return 停车场员工
     */
    @Override
    public List<ParkStaff> selectParkStaffList(ParkStaff parkStaff)
    {
        return parkStaffMapper.selectParkStaffList(parkStaff);
    }

    /**
     * 新增停车场员工
     * 
     * @param parkStaff 停车场员工
     * @return 结果
     */
    @Override
    public int insertParkStaff(ParkStaff parkStaff)
    {
        parkStaff.setCreateTime(DateUtils.getNowDate());
        return parkStaffMapper.insertParkStaff(parkStaff);
    }

    /**
     * 修改停车场员工
     * 
     * @param parkStaff 停车场员工
     * @return 结果
     */
    @Override
    public int updateParkStaff(ParkStaff parkStaff)
    {
        parkStaff.setUpdateTime(DateUtils.getNowDate());
        return parkStaffMapper.updateParkStaff(parkStaff);
    }

    /**
     * 批量删除停车场员工
     * 
     * @param staffIds 需要删除的停车场员工主键
     * @return 结果
     */
    @Override
    public int deleteParkStaffByStaffIds(Long[] staffIds)
    {
        return parkStaffMapper.deleteParkStaffByStaffIds(staffIds);
    }

    /**
     * 删除停车场员工信息
     * 
     * @param staffId 停车场员工主键
     * @return 结果
     */
    @Override
    public int deleteParkStaffByStaffId(Long staffId)
    {
        return parkStaffMapper.deleteParkStaffByStaffId(staffId);
    }
}
