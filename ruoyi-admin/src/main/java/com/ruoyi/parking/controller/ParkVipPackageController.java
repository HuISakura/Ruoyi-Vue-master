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
import com.ruoyi.parking.domain.ParkVipPackage;
import com.ruoyi.parking.service.IParkVipPackageService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 停车套餐规则Controller
 * 
 * @author ruoyi
 * @date 2026-03-19
 */
@RestController
@RequestMapping("/parking/package")
public class ParkVipPackageController extends BaseController
{
    @Autowired
    private IParkVipPackageService parkVipPackageService;

    /**
     * 查询停车套餐规则列表
     */
    @PreAuthorize("@ss.hasPermi('parking:package:list')")
    @GetMapping("/list")
    public TableDataInfo list(ParkVipPackage parkVipPackage)
    {
        startPage();
        List<ParkVipPackage> list = parkVipPackageService.selectParkVipPackageList(parkVipPackage);
        return getDataTable(list);
    }

    /**
     * 导出停车套餐规则列表
     */
    @PreAuthorize("@ss.hasPermi('parking:package:export')")
    @Log(title = "停车套餐规则", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, ParkVipPackage parkVipPackage)
    {
        List<ParkVipPackage> list = parkVipPackageService.selectParkVipPackageList(parkVipPackage);
        ExcelUtil<ParkVipPackage> util = new ExcelUtil<ParkVipPackage>(ParkVipPackage.class);
        util.exportExcel(response, list, "停车套餐规则数据");
    }

    /**
     * 获取停车套餐规则详细信息
     */
    @PreAuthorize("@ss.hasPermi('parking:package:query')")
    @GetMapping(value = "/{packageId}")
    public AjaxResult getInfo(@PathVariable("packageId") Long packageId)
    {
        return success(parkVipPackageService.selectParkVipPackageByPackageId(packageId));
    }

    /**
     * 新增停车套餐规则
     */
    @PreAuthorize("@ss.hasPermi('parking:package:add')")
    @Log(title = "停车套餐规则", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody ParkVipPackage parkVipPackage)
    {
        return toAjax(parkVipPackageService.insertParkVipPackage(parkVipPackage));
    }

    /**
     * 修改停车套餐规则
     */
    @PreAuthorize("@ss.hasPermi('parking:package:edit')")
    @Log(title = "停车套餐规则", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody ParkVipPackage parkVipPackage)
    {
        return toAjax(parkVipPackageService.updateParkVipPackage(parkVipPackage));
    }

    /**
     * 删除停车套餐规则
     */
    @PreAuthorize("@ss.hasPermi('parking:package:remove')")
    @Log(title = "停车套餐规则", businessType = BusinessType.DELETE)
	@DeleteMapping("/{packageIds}")
    public AjaxResult remove(@PathVariable Long[] packageIds)
    {
        return toAjax(parkVipPackageService.deleteParkVipPackageByPackageIds(packageIds));
    }
}
