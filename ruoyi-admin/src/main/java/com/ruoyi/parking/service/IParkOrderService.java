package com.ruoyi.parking.service;

import java.util.List;
import com.ruoyi.parking.domain.ParkOrder;

/**
 * 订单管理Service接口
 * 
 * @author ruoyi
 * @date 2026-03-16
 */
public interface IParkOrderService 
{
    /**
     * 查询订单管理
     * 
     * @param orderId 订单管理主键
     * @return 订单管理
     */
    public ParkOrder selectParkOrderByOrderId(Long orderId);

    /**
     * 查询订单管理列表
     * 
     * @param parkOrder 订单管理
     * @return 订单管理集合
     */
    public List<ParkOrder> selectParkOrderList(ParkOrder parkOrder);

    /**
     * 新增订单管理
     * 
     * @param parkOrder 订单管理
     * @return 结果
     */
    public int insertParkOrder(ParkOrder parkOrder);

    /**
     * 修改订单管理
     * 
     * @param parkOrder 订单管理
     * @return 结果
     */
    public int updateParkOrder(ParkOrder parkOrder);

    /**
     * 批量删除订单管理
     * 
     * @param orderIds 需要删除的订单管理主键集合
     * @return 结果
     */
    public int deleteParkOrderByOrderIds(Long[] orderIds);

    /**
     * 删除订单管理信息
     * 
     * @param orderId 订单管理主键
     * @return 结果
     */
    public int deleteParkOrderByOrderId(Long orderId);
}
