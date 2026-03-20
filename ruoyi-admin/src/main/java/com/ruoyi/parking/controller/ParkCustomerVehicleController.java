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
import com.ruoyi.parking.domain.ParkCustomerVehicle;
import com.ruoyi.parking.service.IParkCustomerVehicleService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 客户与车辆绑定关系Controller
 * 
 * @author ruoyi
 * @date 2026-03-19
 */
@RestController
@RequestMapping("/parking/customer_vehicle")
public class ParkCustomerVehicleController extends BaseController
{
    @Autowired
    private IParkCustomerVehicleService parkCustomerVehicleService;

    /**
     * 查询客户与车辆绑定关系列表
     */
    @PreAuthorize("@ss.hasPermi('parking:vehicle:list')")
    @GetMapping("/list")
    public TableDataInfo list(ParkCustomerVehicle parkCustomerVehicle)
    {
        startPage();
        List<ParkCustomerVehicle> list = parkCustomerVehicleService.selectParkCustomerVehicleList(parkCustomerVehicle);
        return getDataTable(list);
    }

    /**
     * 导出客户与车辆绑定关系列表
     */
    @PreAuthorize("@ss.hasPermi('parking:vehicle:export')")
    @Log(title = "客户与车辆绑定关系", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, ParkCustomerVehicle parkCustomerVehicle)
    {
        List<ParkCustomerVehicle> list = parkCustomerVehicleService.selectParkCustomerVehicleList(parkCustomerVehicle);
        ExcelUtil<ParkCustomerVehicle> util = new ExcelUtil<ParkCustomerVehicle>(ParkCustomerVehicle.class);
        util.exportExcel(response, list, "客户与车辆绑定关系数据");
    }

    /**
     * 获取客户与车辆绑定关系详细信息
     */
    @PreAuthorize("@ss.hasPermi('parking:vehicle:query')")
    @GetMapping(value = "/{bindId}")
    public AjaxResult getInfo(@PathVariable("bindId") Long bindId)
    {
        return success(parkCustomerVehicleService.selectParkCustomerVehicleByBindId(bindId));
    }

    /**
     * 新增客户与车辆绑定关系
     */
    @PreAuthorize("@ss.hasPermi('parking:vehicle:add')")
    @Log(title = "客户与车辆绑定关系", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody ParkCustomerVehicle parkCustomerVehicle)
    {
        return toAjax(parkCustomerVehicleService.insertParkCustomerVehicle(parkCustomerVehicle));
    }

    /**
     * 修改客户与车辆绑定关系
     */
    @PreAuthorize("@ss.hasPermi('parking:vehicle:edit')")
    @Log(title = "客户与车辆绑定关系", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody ParkCustomerVehicle parkCustomerVehicle)
    {
        return toAjax(parkCustomerVehicleService.updateParkCustomerVehicle(parkCustomerVehicle));
    }

    /**
     * 删除客户与车辆绑定关系
     */
    @PreAuthorize("@ss.hasPermi('parking:vehicle:remove')")
    @Log(title = "客户与车辆绑定关系", businessType = BusinessType.DELETE)
	@DeleteMapping("/{bindIds}")
    public AjaxResult remove(@PathVariable Long[] bindIds)
    {
        return toAjax(parkCustomerVehicleService.deleteParkCustomerVehicleByBindIds(bindIds));
    }
}
