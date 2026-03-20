package com.ruoyi.parking.service;

import java.util.List;
import com.ruoyi.parking.domain.ParkVipVehicle;

/**
 * 长租/VIP车辆Service接口
 * 
 * @author ruoyi
 * @date 2026-03-19
 */
public interface IParkVipVehicleService 
{
    /**
     * 查询长租/VIP车辆
     * 
     * @param vipId 长租/VIP车辆主键
     * @return 长租/VIP车辆
     */
    public ParkVipVehicle selectParkVipVehicleByVipId(Long vipId);

    /**
     * 查询长租/VIP车辆列表
     * 
     * @param parkVipVehicle 长租/VIP车辆
     * @return 长租/VIP车辆集合
     */
    public List<ParkVipVehicle> selectParkVipVehicleList(ParkVipVehicle parkVipVehicle);

    /**
     * 新增长租/VIP车辆
     * 
     * @param parkVipVehicle 长租/VIP车辆
     * @return 结果
     */
    public int insertParkVipVehicle(ParkVipVehicle parkVipVehicle);

    /**
     * 修改长租/VIP车辆
     * 
     * @param parkVipVehicle 长租/VIP车辆
     * @return 结果
     */
    public int updateParkVipVehicle(ParkVipVehicle parkVipVehicle);

    /**
     * 批量删除长租/VIP车辆
     * 
     * @param vipIds 需要删除的长租/VIP车辆主键集合
     * @return 结果
     */
    public int deleteParkVipVehicleByVipIds(Long[] vipIds);

    /**
     * 删除长租/VIP车辆信息
     * 
     * @param vipId 长租/VIP车辆主键
     * @return 结果
     */
    public int deleteParkVipVehicleByVipId(Long vipId);
}
