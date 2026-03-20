package com.ruoyi.parking.service;

import java.util.List;
import com.ruoyi.parking.domain.ParkCustomerVehicle;

/**
 * 客户与车辆绑定关系Service接口
 * 
 * @author ruoyi
 * @date 2026-03-19
 */
public interface IParkCustomerVehicleService 
{
    /**
     * 查询客户与车辆绑定关系
     * 
     * @param bindId 客户与车辆绑定关系主键
     * @return 客户与车辆绑定关系
     */
    public ParkCustomerVehicle selectParkCustomerVehicleByBindId(Long bindId);

    /**
     * 查询客户与车辆绑定关系列表
     * 
     * @param parkCustomerVehicle 客户与车辆绑定关系
     * @return 客户与车辆绑定关系集合
     */
    public List<ParkCustomerVehicle> selectParkCustomerVehicleList(ParkCustomerVehicle parkCustomerVehicle);

    /**
     * 新增客户与车辆绑定关系
     * 
     * @param parkCustomerVehicle 客户与车辆绑定关系
     * @return 结果
     */
    public int insertParkCustomerVehicle(ParkCustomerVehicle parkCustomerVehicle);

    /**
     * 修改客户与车辆绑定关系
     * 
     * @param parkCustomerVehicle 客户与车辆绑定关系
     * @return 结果
     */
    public int updateParkCustomerVehicle(ParkCustomerVehicle parkCustomerVehicle);

    /**
     * 批量删除客户与车辆绑定关系
     * 
     * @param bindIds 需要删除的客户与车辆绑定关系主键集合
     * @return 结果
     */
    public int deleteParkCustomerVehicleByBindIds(Long[] bindIds);

    /**
     * 删除客户与车辆绑定关系信息
     * 
     * @param bindId 客户与车辆绑定关系主键
     * @return 结果
     */
    public int deleteParkCustomerVehicleByBindId(Long bindId);
}
