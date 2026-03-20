package com.ruoyi.parking.mapper;

import java.util.List;
import com.ruoyi.parking.domain.ParkCoupon;

/**
 * 停车优惠券Mapper接口
 * 
 * @author ruoyi
 * @date 2026-03-19
 */
public interface ParkCouponMapper 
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
     * 删除停车优惠券
     * 
     * @param couponId 停车优惠券主键
     * @return 结果
     */
    public int deleteParkCouponByCouponId(Long couponId);

    /**
     * 批量删除停车优惠券
     * 
     * @param couponIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteParkCouponByCouponIds(Long[] couponIds);
}
