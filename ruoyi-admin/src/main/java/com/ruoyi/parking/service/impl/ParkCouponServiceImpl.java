package com.ruoyi.parking.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.parking.mapper.ParkCouponMapper;
import com.ruoyi.parking.domain.ParkCoupon;
import com.ruoyi.parking.service.IParkCouponService;

/**
 * 停车优惠券Service业务层处理
 * 
 * @author ruoyi
 * @date 2026-03-19
 */
@Service
public class ParkCouponServiceImpl implements IParkCouponService 
{
    @Autowired
    private ParkCouponMapper parkCouponMapper;

    /**
     * 查询停车优惠券
     * 
     * @param couponId 停车优惠券主键
     * @return 停车优惠券
     */
    @Override
    public ParkCoupon selectParkCouponByCouponId(Long couponId)
    {
        return parkCouponMapper.selectParkCouponByCouponId(couponId);
    }

    /**
     * 查询停车优惠券列表
     * 
     * @param parkCoupon 停车优惠券
     * @return 停车优惠券
     */
    @Override
    public List<ParkCoupon> selectParkCouponList(ParkCoupon parkCoupon)
    {
        return parkCouponMapper.selectParkCouponList(parkCoupon);
    }

    /**
     * 新增停车优惠券
     * 
     * @param parkCoupon 停车优惠券
     * @return 结果
     */
    @Override
    public int insertParkCoupon(ParkCoupon parkCoupon)
    {
        parkCoupon.setCreateTime(DateUtils.getNowDate());
        return parkCouponMapper.insertParkCoupon(parkCoupon);
    }

    /**
     * 修改停车优惠券
     * 
     * @param parkCoupon 停车优惠券
     * @return 结果
     */
    @Override
    public int updateParkCoupon(ParkCoupon parkCoupon)
    {
        return parkCouponMapper.updateParkCoupon(parkCoupon);
    }

    /**
     * 批量删除停车优惠券
     * 
     * @param couponIds 需要删除的停车优惠券主键
     * @return 结果
     */
    @Override
    public int deleteParkCouponByCouponIds(Long[] couponIds)
    {
        return parkCouponMapper.deleteParkCouponByCouponIds(couponIds);
    }

    /**
     * 删除停车优惠券信息
     * 
     * @param couponId 停车优惠券主键
     * @return 结果
     */
    @Override
    public int deleteParkCouponByCouponId(Long couponId)
    {
        return parkCouponMapper.deleteParkCouponByCouponId(couponId);
    }
}
