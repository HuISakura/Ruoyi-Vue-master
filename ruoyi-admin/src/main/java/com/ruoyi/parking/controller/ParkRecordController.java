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
import com.ruoyi.parking.domain.ParkRecord;
import com.ruoyi.parking.service.IParkRecordService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 进出记录Controller
 * 
 * @author ruoyi
 * @date 2026-03-16
 */
@RestController
@RequestMapping("/parking/record")
public class ParkRecordController extends BaseController
{
    @Autowired
    private IParkRecordService parkRecordService;

    /**
     * 查询进出记录列表
     */
    @PreAuthorize("@ss.hasPermi('parking:record:list')")
    @GetMapping("/list")
    public TableDataInfo list(ParkRecord parkRecord)
    {
        startPage();
        List<ParkRecord> list = parkRecordService.selectParkRecordList(parkRecord);
        return getDataTable(list);
    }

    /**
     * 导出进出记录列表
     */
    @PreAuthorize("@ss.hasPermi('parking:record:export')")
    @Log(title = "进出记录", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, ParkRecord parkRecord)
    {
        List<ParkRecord> list = parkRecordService.selectParkRecordList(parkRecord);
        ExcelUtil<ParkRecord> util = new ExcelUtil<ParkRecord>(ParkRecord.class);
        util.exportExcel(response, list, "进出记录数据");
    }

    /**
     * 获取进出记录详细信息
     */
    @PreAuthorize("@ss.hasPermi('parking:record:query')")
    @GetMapping(value = "/{recordId}")
    public AjaxResult getInfo(@PathVariable("recordId") Long recordId)
    {
        return success(parkRecordService.selectParkRecordByRecordId(recordId));
    }

    /**
     * 新增进出记录
     */
    @PreAuthorize("@ss.hasPermi('parking:record:add')")
    @Log(title = "进出记录", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody ParkRecord parkRecord)
    {
        return toAjax(parkRecordService.insertParkRecord(parkRecord));
    }

    /**
     * 修改进出记录
     */
    @PreAuthorize("@ss.hasPermi('parking:record:edit')")
    @Log(title = "进出记录", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody ParkRecord parkRecord)
    {
        return toAjax(parkRecordService.updateParkRecord(parkRecord));
    }

    /**
     * 删除进出记录
     */
    @PreAuthorize("@ss.hasPermi('parking:record:remove')")
    @Log(title = "进出记录", businessType = BusinessType.DELETE)
	@DeleteMapping("/{recordIds}")
    public AjaxResult remove(@PathVariable Long[] recordIds)
    {
        return toAjax(parkRecordService.deleteParkRecordByRecordIds(recordIds));
    }
}
