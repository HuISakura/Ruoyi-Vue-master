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
import com.ruoyi.parking.domain.ParkArea;
import com.ruoyi.parking.service.IParkAreaService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 区域管理Controller
 * 
 * @author ruoyi
 * @date 2026-03-16
 */
@RestController
@RequestMapping("/parking/area")
public class ParkAreaController extends BaseController
{
    @Autowired
    private IParkAreaService parkAreaService;

    /**
     * 查询区域管理列表
     */
    @PreAuthorize("@ss.hasPermi('parking:area:list')")
    @GetMapping("/list")
    public TableDataInfo list(ParkArea parkArea)
    {
        startPage();
        List<ParkArea> list = parkAreaService.selectParkAreaList(parkArea);
        return getDataTable(list);
    }

    /**
     * 导出区域管理列表
     */
    @PreAuthorize("@ss.hasPermi('parking:area:export')")
    @Log(title = "区域管理", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, ParkArea parkArea)
    {
        List<ParkArea> list = parkAreaService.selectParkAreaList(parkArea);
        ExcelUtil<ParkArea> util = new ExcelUtil<ParkArea>(ParkArea.class);
        util.exportExcel(response, list, "区域管理数据");
    }

    /**
     * 获取区域管理详细信息
     */
    @PreAuthorize("@ss.hasPermi('parking:area:query')")
    @GetMapping(value = "/{areaId}")
    public AjaxResult getInfo(@PathVariable("areaId") Long areaId)
    {
        return success(parkAreaService.selectParkAreaByAreaId(areaId));
    }

    /**
     * 新增区域管理
     */
    @PreAuthorize("@ss.hasPermi('parking:area:add')")
    @Log(title = "区域管理", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody ParkArea parkArea)
    {
        return toAjax(parkAreaService.insertParkArea(parkArea));
    }

    /**
     * 修改区域管理
     */
    @PreAuthorize("@ss.hasPermi('parking:area:edit')")
    @Log(title = "区域管理", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody ParkArea parkArea)
    {
        return toAjax(parkAreaService.updateParkArea(parkArea));
    }

    /**
     * 删除区域管理
     */
    @PreAuthorize("@ss.hasPermi('parking:area:remove')")
    @Log(title = "区域管理", businessType = BusinessType.DELETE)
	@DeleteMapping("/{areaIds}")
    public AjaxResult remove(@PathVariable Long[] areaIds)
    {
        return toAjax(parkAreaService.deleteParkAreaByAreaIds(areaIds));
    }
}
