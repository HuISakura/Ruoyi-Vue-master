package com.ruoyi.parking.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import jakarta.annotation.Resource;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.parking.mapper.ParkVehicleMapper;
import com.ruoyi.parking.domain.ParkVehicle;
import com.ruoyi.parking.service.IParkVehicleService;

/**
 * 车辆管理Service业务层处理
 * 
 * @author ruoyi
 * @date 2026-03-16
 */
@Service
public class ParkVehicleServiceImpl implements IParkVehicleService 
{
    @Resource
    private ParkVehicleMapper parkVehicleMapper;

    /**
     * 查询车辆管理
     * 
     * @param vehicleId 车辆管理主键
     * @return 车辆管理
     */
    @Override
    public ParkVehicle selectParkVehicleByVehicleId(Long vehicleId)
    {
        return parkVehicleMapper.selectParkVehicleByVehicleId(vehicleId);
    }

    /**
     * 查询车辆管理列表
     * 
     * @param parkVehicle 车辆管理
     * @return 车辆管理
     */
    @Override
    public List<ParkVehicle> selectParkVehicleList(ParkVehicle parkVehicle)
    {
        return parkVehicleMapper.selectParkVehicleList(parkVehicle);
    }

    /**
     * 新增车辆管理
     * 
     * @param parkVehicle 车辆管理
     * @return 结果
     */
    @Override
    public int insertParkVehicle(ParkVehicle parkVehicle)
    {
        parkVehicle.setCreateTime(DateUtils.getNowDate());
        return parkVehicleMapper.insertParkVehicle(parkVehicle);
    }

    /**
     * 修改车辆管理
     * 
     * @param parkVehicle 车辆管理
     * @return 结果
     */
    @Override
    public int updateParkVehicle(ParkVehicle parkVehicle)
    {
        parkVehicle.setUpdateTime(DateUtils.getNowDate());
        return parkVehicleMapper.updateParkVehicle(parkVehicle);
    }

    /**
     * 批量删除车辆管理
     * 
     * @param vehicleIds 需要删除的车辆管理主键
     * @return 结果
     */
    @Override
    public int deleteParkVehicleByVehicleIds(Long[] vehicleIds)
    {
        return parkVehicleMapper.deleteParkVehicleByVehicleIds(vehicleIds);
    }

    /**
     * 删除车辆管理信息
     * 
     * @param vehicleId 车辆管理主键
     * @return 结果
     */
    @Override
    public int deleteParkVehicleByVehicleId(Long vehicleId)
    {
        return parkVehicleMapper.deleteParkVehicleByVehicleId(vehicleId);
    }
}
