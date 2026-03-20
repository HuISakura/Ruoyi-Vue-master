package com.ruoyi.parking.service;

import java.util.List;
import com.ruoyi.parking.domain.ParkVehicle;

/**
 * 车辆管理Service接口
 * 
 * @author ruoyi
 * @date 2026-03-16
 */
public interface IParkVehicleService 
{
    /**
     * 查询车辆管理
     * 
     * @param vehicleId 车辆管理主键
     * @return 车辆管理
     */
    public ParkVehicle selectParkVehicleByVehicleId(Long vehicleId);

    /**
     * 查询车辆管理列表
     * 
     * @param parkVehicle 车辆管理
     * @return 车辆管理集合
     */
    public List<ParkVehicle> selectParkVehicleList(ParkVehicle parkVehicle);

    /**
     * 新增车辆管理
     * 
     * @param parkVehicle 车辆管理
     * @return 结果
     */
    public int insertParkVehicle(ParkVehicle parkVehicle);

    /**
     * 修改车辆管理
     * 
     * @param parkVehicle 车辆管理
     * @return 结果
     */
    public int updateParkVehicle(ParkVehicle parkVehicle);

    /**
     * 批量删除车辆管理
     * 
     * @param vehicleIds 需要删除的车辆管理主键集合
     * @return 结果
     */
    public int deleteParkVehicleByVehicleIds(Long[] vehicleIds);

    /**
     * 删除车辆管理信息
     * 
     * @param vehicleId 车辆管理主键
     * @return 结果
     */
    public int deleteParkVehicleByVehicleId(Long vehicleId);
}
