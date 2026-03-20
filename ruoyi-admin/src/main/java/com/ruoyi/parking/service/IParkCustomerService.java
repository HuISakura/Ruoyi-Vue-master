package com.ruoyi.parking.service;

import java.util.List;
import com.ruoyi.parking.domain.ParkCustomer;

/**
 * C端客户信息Service接口
 * 
 * @author ruoyi
 * @date 2026-03-19
 */
public interface IParkCustomerService 
{
    /**
     * 查询C端客户信息
     * 
     * @param customerId C端客户信息主键
     * @return C端客户信息
     */
    public ParkCustomer selectParkCustomerByCustomerId(Long customerId);

    /**
     * 查询C端客户信息列表
     * 
     * @param parkCustomer C端客户信息
     * @return C端客户信息集合
     */
    public List<ParkCustomer> selectParkCustomerList(ParkCustomer parkCustomer);

    /**
     * 新增C端客户信息
     * 
     * @param parkCustomer C端客户信息
     * @return 结果
     */
    public int insertParkCustomer(ParkCustomer parkCustomer);

    /**
     * 修改C端客户信息
     * 
     * @param parkCustomer C端客户信息
     * @return 结果
     */
    public int updateParkCustomer(ParkCustomer parkCustomer);

    /**
     * 批量删除C端客户信息
     * 
     * @param customerIds 需要删除的C端客户信息主键集合
     * @return 结果
     */
    public int deleteParkCustomerByCustomerIds(Long[] customerIds);

    /**
     * 删除C端客户信息信息
     * 
     * @param customerId C端客户信息主键
     * @return 结果
     */
    public int deleteParkCustomerByCustomerId(Long customerId);
}
