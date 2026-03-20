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
import com.ruoyi.parking.domain.ParkRoster;
import com.ruoyi.parking.service.IParkRosterService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 黑白名单Controller
 * 
 * @author ruoyi
 * @date 2026-03-19
 */
@RestController
@RequestMapping("/parking/roster")
public class ParkRosterController extends BaseController
{
    @Autowired
    private IParkRosterService parkRosterService;

    /**
     * 查询黑白名单列表
     */
    @PreAuthorize("@ss.hasPermi('parking:roster:list')")
    @GetMapping("/list")
    public TableDataInfo list(ParkRoster parkRoster)
    {
        startPage();
        List<ParkRoster> list = parkRosterService.selectParkRosterList(parkRoster);
        return getDataTable(list);
    }

    /**
     * 导出黑白名单列表
     */
    @PreAuthorize("@ss.hasPermi('parking:roster:export')")
    @Log(title = "黑白名单", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, ParkRoster parkRoster)
    {
        List<ParkRoster> list = parkRosterService.selectParkRosterList(parkRoster);
        ExcelUtil<ParkRoster> util = new ExcelUtil<ParkRoster>(ParkRoster.class);
        util.exportExcel(response, list, "黑白名单数据");
    }

    /**
     * 获取黑白名单详细信息
     */
    @PreAuthorize("@ss.hasPermi('parking:roster:query')")
    @GetMapping(value = "/{rosterId}")
    public AjaxResult getInfo(@PathVariable("rosterId") Long rosterId)
    {
        return success(parkRosterService.selectParkRosterByRosterId(rosterId));
    }

    /**
     * 新增黑白名单
     */
    @PreAuthorize("@ss.hasPermi('parking:roster:add')")
    @Log(title = "黑白名单", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody ParkRoster parkRoster)
    {
        return toAjax(parkRosterService.insertParkRoster(parkRoster));
    }

    /**
     * 修改黑白名单
     */
    @PreAuthorize("@ss.hasPermi('parking:roster:edit')")
    @Log(title = "黑白名单", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody ParkRoster parkRoster)
    {
        return toAjax(parkRosterService.updateParkRoster(parkRoster));
    }

    /**
     * 删除黑白名单
     */
    @PreAuthorize("@ss.hasPermi('parking:roster:remove')")
    @Log(title = "黑白名单", businessType = BusinessType.DELETE)
	@DeleteMapping("/{rosterIds}")
    public AjaxResult remove(@PathVariable Long[] rosterIds)
    {
        return toAjax(parkRosterService.deleteParkRosterByRosterIds(rosterIds));
    }
}
