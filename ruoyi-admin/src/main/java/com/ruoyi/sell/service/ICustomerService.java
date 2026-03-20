package com.ruoyi.sell.service;

import java.util.List;
import com.ruoyi.sell.domain.Customer;

/**
 * 客户基础信息Service接口
 * 
 * @author ruoyi
 * @date 2026-03-16
 */
public interface ICustomerService 
{
    /**
     * 查询客户基础信息
     * 
     * @param customerId 客户基础信息主键
     * @return 客户基础信息
     */
    public Customer selectCustomerByCustomerId(String customerId);

    /**
     * 查询客户基础信息列表
     * 
     * @param customer 客户基础信息
     * @return 客户基础信息集合
     */
    public List<Customer> selectCustomerList(Customer customer);

    /**
     * 新增客户基础信息
     * 
     * @param customer 客户基础信息
     * @return 结果
     */
    public int insertCustomer(Customer customer);

    /**
     * 修改客户基础信息
     * 
     * @param customer 客户基础信息
     * @return 结果
     */
    public int updateCustomer(Customer customer);

    /**
     * 批量删除客户基础信息
     * 
     * @param customerIds 需要删除的客户基础信息主键集合
     * @return 结果
     */
    public int deleteCustomerByCustomerIds(String[] customerIds);

    /**
     * 删除客户基础信息信息
     * 
     * @param customerId 客户基础信息主键
     * @return 结果
     */
    public int deleteCustomerByCustomerId(String customerId);
}
