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
import com.ruoyi.parking.domain.ParkShift;
import com.ruoyi.parking.service.IParkShiftService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 班次信息Controller
 * 
 * @author ruoyi
 * @date 2026-03-19
 */
@RestController
@RequestMapping("/parking/shift")
public class ParkShiftController extends BaseController
{
    @Autowired
    private IParkShiftService parkShiftService;

    /**
     * 查询班次信息列表
     */
    @PreAuthorize("@ss.hasPermi('parking:shift:list')")
    @GetMapping("/list")
    public TableDataInfo list(ParkShift parkShift)
    {
        startPage();
        List<ParkShift> list = parkShiftService.selectParkShiftList(parkShift);
        return getDataTable(list);
    }

    /**
     * 导出班次信息列表
     */
    @PreAuthorize("@ss.hasPermi('parking:shift:export')")
    @Log(title = "班次信息", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, ParkShift parkShift)
    {
        List<ParkShift> list = parkShiftService.selectParkShiftList(parkShift);
        ExcelUtil<ParkShift> util = new ExcelUtil<ParkShift>(ParkShift.class);
        util.exportExcel(response, list, "班次信息数据");
    }

    /**
     * 获取班次信息详细信息
     */
    @PreAuthorize("@ss.hasPermi('parking:shift:query')")
    @GetMapping(value = "/{shiftId}")
    public AjaxResult getInfo(@PathVariable("shiftId") Long shiftId)
    {
        return success(parkShiftService.selectParkShiftByShiftId(shiftId));
    }

    /**
     * 新增班次信息
     */
    @PreAuthorize("@ss.hasPermi('parking:shift:add')")
    @Log(title = "班次信息", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody ParkShift parkShift)
    {
        return toAjax(parkShiftService.insertParkShift(parkShift));
    }

    /**
     * 修改班次信息
     */
    @PreAuthorize("@ss.hasPermi('parking:shift:edit')")
    @Log(title = "班次信息", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody ParkShift parkShift)
    {
        return toAjax(parkShiftService.updateParkShift(parkShift));
    }

    /**
     * 删除班次信息
     */
    @PreAuthorize("@ss.hasPermi('parking:shift:remove')")
    @Log(title = "班次信息", businessType = BusinessType.DELETE)
	@DeleteMapping("/{shiftIds}")
    public AjaxResult remove(@PathVariable Long[] shiftIds)
    {
        return toAjax(parkShiftService.deleteParkShiftByShiftIds(shiftIds));
    }
}
