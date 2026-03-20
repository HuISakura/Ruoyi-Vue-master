package com.ruoyi.parking.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import jakarta.annotation.Resource;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.parking.mapper.ParkOrderMapper;
import com.ruoyi.parking.domain.ParkOrder;
import com.ruoyi.parking.service.IParkOrderService;

/**
 * 订单管理Service业务层处理
 * 
 * @author ruoyi
 * @date 2026-03-16
 */
@Service
public class ParkOrderServiceImpl implements IParkOrderService 
{
    @Resource
    private ParkOrderMapper parkOrderMapper;

    /**
     * 查询订单管理
     * 
     * @param orderId 订单管理主键
     * @return 订单管理
     */
    @Override
    public ParkOrder selectParkOrderByOrderId(Long orderId)
    {
        return parkOrderMapper.selectParkOrderByOrderId(orderId);
    }

    /**
     * 查询订单管理列表
     * 
     * @param parkOrder 订单管理
     * @return 订单管理
     */
    @Override
    public List<ParkOrder> selectParkOrderList(ParkOrder parkOrder)
    {
        return parkOrderMapper.selectParkOrderList(parkOrder);
    }

    /**
     * 新增订单管理
     * 
     * @param parkOrder 订单管理
     * @return 结果
     */
    @Override
    public int insertParkOrder(ParkOrder parkOrder)
    {
        parkOrder.setCreateTime(DateUtils.getNowDate());
        return parkOrderMapper.insertParkOrder(parkOrder);
    }

    /**
     * 修改订单管理
     * 
     * @param parkOrder 订单管理
     * @return 结果
     */
    @Override
    public int updateParkOrder(ParkOrder parkOrder)
    {
        parkOrder.setUpdateTime(DateUtils.getNowDate());
        return parkOrderMapper.updateParkOrder(parkOrder);
    }

    /**
     * 批量删除订单管理
     * 
     * @param orderIds 需要删除的订单管理主键
     * @return 结果
     */
    @Override
    public int deleteParkOrderByOrderIds(Long[] orderIds)
    {
        return parkOrderMapper.deleteParkOrderByOrderIds(orderIds);
    }

    /**
     * 删除订单管理信息
     * 
     * @param orderId 订单管理主键
     * @return 结果
     */
    @Override
    public int deleteParkOrderByOrderId(Long orderId)
    {
        return parkOrderMapper.deleteParkOrderByOrderId(orderId);
    }
}
