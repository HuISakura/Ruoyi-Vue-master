package com.ruoyi.parking.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.parking.mapper.ParkCustomerVehicleMapper;
import com.ruoyi.parking.domain.ParkCustomerVehicle;
import com.ruoyi.parking.service.IParkCustomerVehicleService;

/**
 * 客户与车辆绑定关系Service业务层处理
 * 
 * @author ruoyi
 * @date 2026-03-19
 */
@Service
public class ParkCustomerVehicleServiceImpl implements IParkCustomerVehicleService 
{
    @Autowired
    private ParkCustomerVehicleMapper parkCustomerVehicleMapper;

    /**
     * 查询客户与车辆绑定关系
     * 
     * @param bindId 客户与车辆绑定关系主键
     * @return 客户与车辆绑定关系
     */
    @Override
    public ParkCustomerVehicle selectParkCustomerVehicleByBindId(Long bindId)
    {
        return parkCustomerVehicleMapper.selectParkCustomerVehicleByBindId(bindId);
    }

    /**
     * 查询客户与车辆绑定关系列表
     * 
     * @param parkCustomerVehicle 客户与车辆绑定关系
     * @return 客户与车辆绑定关系
     */
    @Override
    public List<ParkCustomerVehicle> selectParkCustomerVehicleList(ParkCustomerVehicle parkCustomerVehicle)
    {
        return parkCustomerVehicleMapper.selectParkCustomerVehicleList(parkCustomerVehicle);
    }

    /**
     * 新增客户与车辆绑定关系
     * 
     * @param parkCustomerVehicle 客户与车辆绑定关系
     * @return 结果
     */
    @Override
    public int insertParkCustomerVehicle(ParkCustomerVehicle parkCustomerVehicle)
    {
        return parkCustomerVehicleMapper.insertParkCustomerVehicle(parkCustomerVehicle);
    }

    /**
     * 修改客户与车辆绑定关系
     * 
     * @param parkCustomerVehicle 客户与车辆绑定关系
     * @return 结果
     */
    @Override
    public int updateParkCustomerVehicle(ParkCustomerVehicle parkCustomerVehicle)
    {
        return parkCustomerVehicleMapper.updateParkCustomerVehicle(parkCustomerVehicle);
    }

    /**
     * 批量删除客户与车辆绑定关系
     * 
     * @param bindIds 需要删除的客户与车辆绑定关系主键
     * @return 结果
     */
    @Override
    public int deleteParkCustomerVehicleByBindIds(Long[] bindIds)
    {
        return parkCustomerVehicleMapper.deleteParkCustomerVehicleByBindIds(bindIds);
    }

    /**
     * 删除客户与车辆绑定关系信息
     * 
     * @param bindId 客户与车辆绑定关系主键
     * @return 结果
     */
    @Override
    public int deleteParkCustomerVehicleByBindId(Long bindId)
    {
        return parkCustomerVehicleMapper.deleteParkCustomerVehicleByBindId(bindId);
    }
}
