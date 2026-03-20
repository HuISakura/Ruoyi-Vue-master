package com.ruoyi.parking.service;

import java.util.List;
import com.ruoyi.parking.domain.ParkCoupon;

/**
 * 停车优惠券Service接口
 * 
 * @author ruoyi
 * @date 2026-03-19
 */
public interface IParkCouponService 
{
    /**
     * 查询停车优惠券
     * 
     * @param couponId 停车优惠券主键
     * @return 停车优惠券
     */
    public ParkCoupon selectParkCouponByCouponId(Long couponId);

    /**
     * 查询停车优惠券列表
     * 
     * @param parkCoupon 停车优惠券
     * @return 停车优惠券集合
     */
    public List<ParkCoupon> selectParkCouponList(ParkCoupon parkCoupon);

    /**
     * 新增停车优惠券
     * 
     * @param parkCoupon 停车优惠券
     * @return 结果
     */
    public int insertParkCoupon(ParkCoupon parkCoupon);

    /**
     * 修改停车优惠券
     * 
     * @param parkCoupon 停车优惠券
     * @return 结果
     */
    public int updateParkCoupon(ParkCoupon parkCoupon);

    /**
     * 批量删除停车优惠券
     * 
     * @param couponIds 需要删除的停车优惠券主键集合
     * @return 结果
     */
    public int deleteParkCouponByCouponIds(Long[] couponIds);

    /**
     * 删除停车优惠券信息
     * 
     * @param couponId 停车优惠券主键
     * @return 结果
     */
    public int deleteParkCouponByCouponId(Long couponId);
}
