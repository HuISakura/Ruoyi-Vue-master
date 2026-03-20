package com.ruoyi.parking.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.parking.mapper.ParkVipVehicleMapper;
import com.ruoyi.parking.domain.ParkVipVehicle;
import com.ruoyi.parking.service.IParkVipVehicleService;

/**
 * 长租/VIP车辆Service业务层处理
 * 
 * @author ruoyi
 * @date 2026-03-19
 */
@Service
public class ParkVipVehicleServiceImpl implements IParkVipVehicleService 
{
    @Autowired
    private ParkVipVehicleMapper parkVipVehicleMapper;

    /**
     * 查询长租/VIP车辆
     * 
     * @param vipId 长租/VIP车辆主键
     * @return 长租/VIP车辆
     */
    @Override
    public ParkVipVehicle selectParkVipVehicleByVipId(Long vipId)
    {
        return parkVipVehicleMapper.selectParkVipVehicleByVipId(vipId);
    }

    /**
     * 查询长租/VIP车辆列表
     * 
     * @param parkVipVehicle 长租/VIP车辆
     * @return 长租/VIP车辆
     */
    @Override
    public List<ParkVipVehicle> selectParkVipVehicleList(ParkVipVehicle parkVipVehicle)
    {
        return parkVipVehicleMapper.selectParkVipVehicleList(parkVipVehicle);
    }

    /**
     * 新增长租/VIP车辆
     * 
     * @param parkVipVehicle 长租/VIP车辆
     * @return 结果
     */
    @Override
    public int insertParkVipVehicle(ParkVipVehicle parkVipVehicle)
    {
        parkVipVehicle.setCreateTime(DateUtils.getNowDate());
        return parkVipVehicleMapper.insertParkVipVehicle(parkVipVehicle);
    }

    /**
     * 修改长租/VIP车辆
     * 
     * @param parkVipVehicle 长租/VIP车辆
     * @return 结果
     */
    @Override
    public int updateParkVipVehicle(ParkVipVehicle parkVipVehicle)
    {
        parkVipVehicle.setUpdateTime(DateUtils.getNowDate());
        return parkVipVehicleMapper.updateParkVipVehicle(parkVipVehicle);
    }

    /**
     * 批量删除长租/VIP车辆
     * 
     * @param vipIds 需要删除的长租/VIP车辆主键
     * @return 结果
     */
    @Override
    public int deleteParkVipVehicleByVipIds(Long[] vipIds)
    {
        return parkVipVehicleMapper.deleteParkVipVehicleByVipIds(vipIds);
    }

    /**
     * 删除长租/VIP车辆信息
     * 
     * @param vipId 长租/VIP车辆主键
     * @return 结果
     */
    @Override
    public int deleteParkVipVehicleByVipId(Long vipId)
    {
        return parkVipVehicleMapper.deleteParkVipVehicleByVipId(vipId);
    }
}
