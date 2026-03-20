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
import com.ruoyi.parking.domain.ParkVehicle;
import com.ruoyi.parking.service.IParkVehicleService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 车辆管理Controller
 * 
 * @author ruoyi
 * @date 2026-03-16
 */
@RestController
@RequestMapping("/parking/vehicle")
public class ParkVehicleController extends BaseController
{
    @Autowired
    private IParkVehicleService parkVehicleService;

    /**
     * 查询车辆管理列表
     */
    @PreAuthorize("@ss.hasPermi('parking:vehicle:list')")
    @GetMapping("/list")
    public TableDataInfo list(ParkVehicle parkVehicle)
    {
        startPage();
        List<ParkVehicle> list = parkVehicleService.selectParkVehicleList(parkVehicle);
        return getDataTable(list);
    }

    /**
     * 导出车辆管理列表
     */
    @PreAuthorize("@ss.hasPermi('parking:vehicle:export')")
    @Log(title = "车辆管理", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, ParkVehicle parkVehicle)
    {
        List<ParkVehicle> list = parkVehicleService.selectParkVehicleList(parkVehicle);
        ExcelUtil<ParkVehicle> util = new ExcelUtil<ParkVehicle>(ParkVehicle.class);
        util.exportExcel(response, list, "车辆管理数据");
    }

    /**
     * 获取车辆管理详细信息
     */
    @PreAuthorize("@ss.hasPermi('parking:vehicle:query')")
    @GetMapping(value = "/{vehicleId}")
    public AjaxResult getInfo(@PathVariable("vehicleId") Long vehicleId)
    {
        return success(parkVehicleService.selectParkVehicleByVehicleId(vehicleId));
    }

    /**
     * 新增车辆管理
     */
    @PreAuthorize("@ss.hasPermi('parking:vehicle:add')")
    @Log(title = "车辆管理", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody ParkVehicle parkVehicle)
    {
        return toAjax(parkVehicleService.insertParkVehicle(parkVehicle));
    }

    /**
     * 修改车辆管理
     */
    @PreAuthorize("@ss.hasPermi('parking:vehicle:edit')")
    @Log(title = "车辆管理", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody ParkVehicle parkVehicle)
    {
        return toAjax(parkVehicleService.updateParkVehicle(parkVehicle));
    }

    /**
     * 删除车辆管理
     */
    @PreAuthorize("@ss.hasPermi('parking:vehicle:remove')")
    @Log(title = "车辆管理", businessType = BusinessType.DELETE)
	@DeleteMapping("/{vehicleIds}")
    public AjaxResult remove(@PathVariable Long[] vehicleIds)
    {
        return toAjax(parkVehicleService.deleteParkVehicleByVehicleIds(vehicleIds));
    }
}
