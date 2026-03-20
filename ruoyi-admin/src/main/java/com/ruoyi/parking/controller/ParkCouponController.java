package com.ruoyi.parking.controller;

import java.util.List;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.ruoyi.common.annotation.Log;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.enums.BusinessType;
import com.ruoyi.parking.domain.ParkCoupon;
import com.ruoyi.parking.service.IParkCouponService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 停车优惠券Controller
 * 
 * @author ruoyi
 * @date 2026-03-19
 */
@RestController
@RequestMapping("/parking/coupon")
public class ParkCouponController extends BaseController
{
    @Autowired
    private IParkCouponService parkCouponService;

    /**
     * 查询停车优惠券列表
     */
    @PreAuthorize("@ss.hasPermi('parking:coupon:list')")
    @GetMapping("/list")
    public TableDataInfo list(ParkCoupon parkCoupon)
    {
        startPage();
        List<ParkCoupon> list = parkCouponService.selectParkCouponList(parkCoupon);
        return getDataTable(list);
    }

    /**
     * 导出停车优惠券列表
     */
    @PreAuthorize("@ss.hasPermi('parking:coupon:export')")
    @Log(title = "停车优惠券", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, ParkCoupon parkCoupon)
    {
        List<ParkCoupon> list = parkCouponService.selectParkCouponList(parkCoupon);
        ExcelUtil<ParkCoupon> util = new ExcelUtil<ParkCoupon>(ParkCoupon.class);
        util.exportExcel(response, list, "停车优惠券数据");
    }

    /**
     * 获取停车优惠券详细信息
     */
    @PreAuthorize("@ss.hasPermi('parking:coupon:query')")
    @GetMapping(value = "/{couponId}")
    public AjaxResult getInfo(@PathVariable("couponId") Long couponId)
    {
        return success(parkCouponService.selectParkCouponByCouponId(couponId));
    }

    /**
     * 新增停车优惠券
     */
    @PreAuthorize("@ss.hasPermi('parking:coupon:add')")
    @Log(title = "停车优惠券", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody ParkCoupon parkCoupon)
    {
        return toAjax(parkCouponService.insertParkCoupon(parkCoupon));
    }

    /**
     * 修改停车优惠券
     */
    @PreAuthorize("@ss.hasPermi('parking:coupon:edit')")
    @Log(title = "停车优惠券", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody ParkCoupon parkCoupon)
    {
        return toAjax(parkCouponService.updateParkCoupon(parkCoupon));
    }

    /**
     * 删除停车优惠券
     */
    @PreAuthorize("@ss.hasPermi('parking:coupon:remove')")
    @Log(title = "停车优惠券", businessType = BusinessType.DELETE)
	@DeleteMapping("/{couponIds}")
    public AjaxResult remove(@PathVariable Long[] couponIds)
    {
        return toAjax(parkCouponService.deleteParkCouponByCouponIds(couponIds));
    }
}
