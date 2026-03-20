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
import com.ruoyi.parking.domain.ParkVipVehicle;
import com.ruoyi.parking.service.IParkVipVehicleService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 长租/VIP车辆Controller
 * 
 * @author ruoyi
 * @date 2026-03-19
 */
@RestController
@RequestMapping("/parking/vehicle1")
public class ParkVipVehicleController extends BaseController
{
    @Autowired
    private IParkVipVehicleService parkVipVehicleService;

    /**
     * 查询长租/VIP车辆列表
     */
    @PreAuthorize("@ss.hasPermi('parking:vehicle:list')")
    @GetMapping("/list")
    public TableDataInfo list(ParkVipVehicle parkVipVehicle)
    {
        startPage();
        List<ParkVipVehicle> list = parkVipVehicleService.selectParkVipVehicleList(parkVipVehicle);
        return getDataTable(list);
    }

    /**
     * 导出长租/VIP车辆列表
     */
    @PreAuthorize("@ss.hasPermi('parking:vehicle:export')")
    @Log(title = "长租/VIP车辆", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, ParkVipVehicle parkVipVehicle)
    {
        List<ParkVipVehicle> list = parkVipVehicleService.selectParkVipVehicleList(parkVipVehicle);
        ExcelUtil<ParkVipVehicle> util = new ExcelUtil<ParkVipVehicle>(ParkVipVehicle.class);
        util.exportExcel(response, list, "长租/VIP车辆数据");
    }

    /**
     * 获取长租/VIP车辆详细信息
     */
    @PreAuthorize("@ss.hasPermi('parking:vehicle:query')")
    @GetMapping(value = "/{vipId}")
    public AjaxResult getInfo(@PathVariable("vipId") Long vipId)
    {
        return success(parkVipVehicleService.selectParkVipVehicleByVipId(vipId));
    }

    /**
     * 新增长租/VIP车辆
     */
    @PreAuthorize("@ss.hasPermi('parking:vehicle:add')")
    @Log(title = "长租/VIP车辆", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody ParkVipVehicle parkVipVehicle)
    {
        return toAjax(parkVipVehicleService.insertParkVipVehicle(parkVipVehicle));
    }

    /**
     * 修改长租/VIP车辆
     */
    @PreAuthorize("@ss.hasPermi('parking:vehicle:edit')")
    @Log(title = "长租/VIP车辆", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody ParkVipVehicle parkVipVehicle)
    {
        return toAjax(parkVipVehicleService.updateParkVipVehicle(parkVipVehicle));
    }

    /**
     * 删除长租/VIP车辆
     */
    @PreAuthorize("@ss.hasPermi('parking:vehicle:remove')")
    @Log(title = "长租/VIP车辆", businessType = BusinessType.DELETE)
	@DeleteMapping("/{vipIds}")
    public AjaxResult remove(@PathVariable Long[] vipIds)
    {
        return toAjax(parkVipVehicleService.deleteParkVipVehicleByVipIds(vipIds));
    }
}
