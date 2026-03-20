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
import com.ruoyi.parking.domain.ParkStaff;
import com.ruoyi.parking.service.IParkStaffService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 停车场员工Controller
 * 
 * @author ruoyi
 * @date 2026-03-19
 */
@RestController
@RequestMapping("/parking/staff")
public class ParkStaffController extends BaseController
{
    @Autowired
    private IParkStaffService parkStaffService;

    /**
     * 查询停车场员工列表
     */
    @PreAuthorize("@ss.hasPermi('parking:staff:list')")
    @GetMapping("/list")
    public TableDataInfo list(ParkStaff parkStaff)
    {
        startPage();
        List<ParkStaff> list = parkStaffService.selectParkStaffList(parkStaff);
        return getDataTable(list);
    }

    /**
     * 导出停车场员工列表
     */
    @PreAuthorize("@ss.hasPermi('parking:staff:export')")
    @Log(title = "停车场员工", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, ParkStaff parkStaff)
    {
        List<ParkStaff> list = parkStaffService.selectParkStaffList(parkStaff);
        ExcelUtil<ParkStaff> util = new ExcelUtil<ParkStaff>(ParkStaff.class);
        util.exportExcel(response, list, "停车场员工数据");
    }

    /**
     * 获取停车场员工详细信息
     */
    @PreAuthorize("@ss.hasPermi('parking:staff:query')")
    @GetMapping(value = "/{staffId}")
    public AjaxResult getInfo(@PathVariable("staffId") Long staffId)
    {
        return success(parkStaffService.selectParkStaffByStaffId(staffId));
    }

    /**
     * 新增停车场员工
     */
    @PreAuthorize("@ss.hasPermi('parking:staff:add')")
    @Log(title = "停车场员工", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody ParkStaff parkStaff)
    {
        return toAjax(parkStaffService.insertParkStaff(parkStaff));
    }

    /**
     * 修改停车场员工
     */
    @PreAuthorize("@ss.hasPermi('parking:staff:edit')")
    @Log(title = "停车场员工", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody ParkStaff parkStaff)
    {
        return toAjax(parkStaffService.updateParkStaff(parkStaff));
    }

    /**
     * 删除停车场员工
     */
    @PreAuthorize("@ss.hasPermi('parking:staff:remove')")
    @Log(title = "停车场员工", businessType = BusinessType.DELETE)
	@DeleteMapping("/{staffIds}")
    public AjaxResult remove(@PathVariable Long[] staffIds)
    {
        return toAjax(parkStaffService.deleteParkStaffByStaffIds(staffIds));
    }
}
