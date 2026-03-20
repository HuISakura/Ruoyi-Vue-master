package com.ruoyi.sell.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.sell.mapper.CustomerMapper;
import com.ruoyi.sell.domain.Customer;
import com.ruoyi.sell.service.ICustomerService;

/**
 * 客户基础信息Service业务层处理
 * 
 * @author ruoyi
 * @date 2026-03-16
 */
@Service
public class CustomerServiceImpl implements ICustomerService 
{
    @Autowired
    private CustomerMapper customerMapper;

    /**
     * 查询客户基础信息
     * 
     * @param customerId 客户基础信息主键
     * @return 客户基础信息
     */
    @Override
    public Customer selectCustomerByCustomerId(String customerId)
    {
        return customerMapper.selectCustomerByCustomerId(customerId);
    }

    /**
     * 查询客户基础信息列表
     * 
     * @param customer 客户基础信息
     * @return 客户基础信息
     */
    @Override
    public List<Customer> selectCustomerList(Customer customer)
    {
        return customerMapper.selectCustomerList(customer);
    }

    /**
     * 新增客户基础信息
     * 
     * @param customer 客户基础信息
     * @return 结果
     */
    @Override
    public int insertCustomer(Customer customer)
    {
        customer.setCreateTime(DateUtils.getNowDate());
        return customerMapper.insertCustomer(customer);
    }

    /**
     * 修改客户基础信息
     * 
     * @param customer 客户基础信息
     * @return 结果
     */
    @Override
    public int updateCustomer(Customer customer)
    {
        customer.setUpdateTime(DateUtils.getNowDate());
        return customerMapper.updateCustomer(customer);
    }

    /**
     * 批量删除客户基础信息
     * 
     * @param customerIds 需要删除的客户基础信息主键
     * @return 结果
     */
    @Override
    public int deleteCustomerByCustomerIds(String[] customerIds)
    {
        return customerMapper.deleteCustomerByCustomerIds(customerIds);
    }

    /**
     * 删除客户基础信息信息
     * 
     * @param customerId 客户基础信息主键
     * @return 结果
     */
    @Override
    public int deleteCustomerByCustomerId(String customerId)
    {
        return customerMapper.deleteCustomerByCustomerId(customerId);
    }
}
