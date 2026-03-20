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
import com.ruoyi.parking.domain.ParkBooth;
import com.ruoyi.parking.service.IParkBoothService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 岗亭信息Controller
 * 
 * @author ruoyi
 * @date 2026-03-19
 */
@RestController
@RequestMapping("/parking/booth")
public class ParkBoothController extends BaseController
{
    @Autowired
    private IParkBoothService parkBoothService;

    /**
     * 查询岗亭信息列表
     */
    @PreAuthorize("@ss.hasPermi('parking:booth:list')")
    @GetMapping("/list")
    public TableDataInfo list(ParkBooth parkBooth)
    {
        startPage();
        List<ParkBooth> list = parkBoothService.selectParkBoothList(parkBooth);
        return getDataTable(list);
    }

    /**
     * 导出岗亭信息列表
     */
    @PreAuthorize("@ss.hasPermi('parking:booth:export')")
    @Log(title = "岗亭信息", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, ParkBooth parkBooth)
    {
        List<ParkBooth> list = parkBoothService.selectParkBoothList(parkBooth);
        ExcelUtil<ParkBooth> util = new ExcelUtil<ParkBooth>(ParkBooth.class);
        util.exportExcel(response, list, "岗亭信息数据");
    }

    /**
     * 获取岗亭信息详细信息
     */
    @PreAuthorize("@ss.hasPermi('parking:booth:query')")
    @GetMapping(value = "/{boothId}")
    public AjaxResult getInfo(@PathVariable("boothId") Long boothId)
    {
        return success(parkBoothService.selectParkBoothByBoothId(boothId));
    }

    /**
     * 新增岗亭信息
     */
    @PreAuthorize("@ss.hasPermi('parking:booth:add')")
    @Log(title = "岗亭信息", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody ParkBooth parkBooth)
    {
        return toAjax(parkBoothService.insertParkBooth(parkBooth));
    }

    /**
     * 修改岗亭信息
     */
    @PreAuthorize("@ss.hasPermi('parking:booth:edit')")
    @Log(title = "岗亭信息", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody ParkBooth parkBooth)
    {
        return toAjax(parkBoothService.updateParkBooth(parkBooth));
    }

    /**
     * 删除岗亭信息
     */
    @PreAuthorize("@ss.hasPermi('parking:booth:remove')")
    @Log(title = "岗亭信息", businessType = BusinessType.DELETE)
	@DeleteMapping("/{boothIds}")
    public AjaxResult remove(@PathVariable Long[] boothIds)
    {
        return toAjax(parkBoothService.deleteParkBoothByBoothIds(boothIds));
    }
}
