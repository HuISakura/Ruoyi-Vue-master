package com.ruoyi.parking.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.parking.mapper.ParkCustomerMapper;
import com.ruoyi.parking.domain.ParkCustomer;
import com.ruoyi.parking.service.IParkCustomerService;

/**
 * C端客户信息Service业务层处理
 * 
 * @author ruoyi
 * @date 2026-03-19
 */
@Service
public class ParkCustomerServiceImpl implements IParkCustomerService 
{
    @Autowired
    private ParkCustomerMapper parkCustomerMapper;

    /**
     * 查询C端客户信息
     * 
     * @param customerId C端客户信息主键
     * @return C端客户信息
     */
    @Override
    public ParkCustomer selectParkCustomerByCustomerId(Long customerId)
    {
        return parkCustomerMapper.selectParkCustomerByCustomerId(customerId);
    }

    /**
     * 查询C端客户信息列表
     * 
     * @param parkCustomer C端客户信息
     * @return C端客户信息
     */
    @Override
    public List<ParkCustomer> selectParkCustomerList(ParkCustomer parkCustomer)
    {
        return parkCustomerMapper.selectParkCustomerList(parkCustomer);
    }

    /**
     * 新增C端客户信息
     * 
     * @param parkCustomer C端客户信息
     * @return 结果
     */
    @Override
    public int insertParkCustomer(ParkCustomer parkCustomer)
    {
        return parkCustomerMapper.insertParkCustomer(parkCustomer);
    }

    /**
     * 修改C端客户信息
     * 
     * @param parkCustomer C端客户信息
     * @return 结果
     */
    @Override
    public int updateParkCustomer(ParkCustomer parkCustomer)
    {
        return parkCustomerMapper.updateParkCustomer(parkCustomer);
    }

    /**
     * 批量删除C端客户信息
     * 
     * @param customerIds 需要删除的C端客户信息主键
     * @return 结果
     */
    @Override
    public int deleteParkCustomerByCustomerIds(Long[] customerIds)
    {
        return parkCustomerMapper.deleteParkCustomerByCustomerIds(customerIds);
    }

    /**
     * 删除C端客户信息信息
     * 
     * @param customerId C端客户信息主键
     * @return 结果
     */
    @Override
    public int deleteParkCustomerByCustomerId(Long customerId)
    {
        return parkCustomerMapper.deleteParkCustomerByCustomerId(customerId);
    }
}
