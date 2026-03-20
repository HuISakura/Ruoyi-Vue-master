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
import com.ruoyi.parking.domain.ParkSchedule;
import com.ruoyi.parking.service.IParkScheduleService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 员工排班Controller
 * 
 * @author ruoyi
 * @date 2026-03-19
 */
@RestController
@RequestMapping("/parking/schedule")
public class ParkScheduleController extends BaseController
{
    @Autowired
    private IParkScheduleService parkScheduleService;

    /**
     * 查询员工排班列表
     */
    @PreAuthorize("@ss.hasPermi('parking:schedule:list')")
    @GetMapping("/list")
    public TableDataInfo list(ParkSchedule parkSchedule)
    {
        startPage();
        List<ParkSchedule> list = parkScheduleService.selectParkScheduleList(parkSchedule);
        return getDataTable(list);
    }

    /**
     * 导出员工排班列表
     */
    @PreAuthorize("@ss.hasPermi('parking:schedule:export')")
    @Log(title = "员工排班", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, ParkSchedule parkSchedule)
    {
        List<ParkSchedule> list = parkScheduleService.selectParkScheduleList(parkSchedule);
        ExcelUtil<ParkSchedule> util = new ExcelUtil<ParkSchedule>(ParkSchedule.class);
        util.exportExcel(response, list, "员工排班数据");
    }

    /**
     * 获取员工排班详细信息
     */
    @PreAuthorize("@ss.hasPermi('parking:schedule:query')")
    @GetMapping(value = "/{scheduleId}")
    public AjaxResult getInfo(@PathVariable("scheduleId") Long scheduleId)
    {
        return success(parkScheduleService.selectParkScheduleByScheduleId(scheduleId));
    }

    /**
     * 新增员工排班
     */
    @PreAuthorize("@ss.hasPermi('parking:schedule:add')")
    @Log(title = "员工排班", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody ParkSchedule parkSchedule)
    {
        return toAjax(parkScheduleService.insertParkSchedule(parkSchedule));
    }

    /**
     * 修改员工排班
     */
    @PreAuthorize("@ss.hasPermi('parking:schedule:edit')")
    @Log(title = "员工排班", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody ParkSchedule parkSchedule)
    {
        return toAjax(parkScheduleService.updateParkSchedule(parkSchedule));
    }

    /**
     * 删除员工排班
     */
    @PreAuthorize("@ss.hasPermi('parking:schedule:remove')")
    @Log(title = "员工排班", businessType = BusinessType.DELETE)
	@DeleteMapping("/{scheduleIds}")
    public AjaxResult remove(@PathVariable Long[] scheduleIds)
    {
        return toAjax(parkScheduleService.deleteParkScheduleByScheduleIds(scheduleIds));
    }
}
