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
import com.ruoyi.parking.domain.ParkCustomer;
import com.ruoyi.parking.service.IParkCustomerService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * C端客户信息Controller
 * 
 * @author ruoyi
 * @date 2026-03-19
 */
@RestController
@RequestMapping("/parking/customer")
public class ParkCustomerController extends BaseController
{
    @Autowired
    private IParkCustomerService parkCustomerService;

    /**
     * 查询C端客户信息列表
     */
    @PreAuthorize("@ss.hasPermi('parking:customer:list')")
    @GetMapping("/list")
    public TableDataInfo list(ParkCustomer parkCustomer)
    {
        startPage();
        List<ParkCustomer> list = parkCustomerService.selectParkCustomerList(parkCustomer);
        return getDataTable(list);
    }

    /**
     * 导出C端客户信息列表
     */
    @PreAuthorize("@ss.hasPermi('parking:customer:export')")
    @Log(title = "C端客户信息", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, ParkCustomer parkCustomer)
    {
        List<ParkCustomer> list = parkCustomerService.selectParkCustomerList(parkCustomer);
        ExcelUtil<ParkCustomer> util = new ExcelUtil<ParkCustomer>(ParkCustomer.class);
        util.exportExcel(response, list, "C端客户信息数据");
    }

    /**
     * 获取C端客户信息详细信息
     */
    @PreAuthorize("@ss.hasPermi('parking:customer:query')")
    @GetMapping(value = "/{customerId}")
    public AjaxResult getInfo(@PathVariable("customerId") Long customerId)
    {
        return success(parkCustomerService.selectParkCustomerByCustomerId(customerId));
    }

    /**
     * 新增C端客户信息
     */
    @PreAuthorize("@ss.hasPermi('parking:customer:add')")
    @Log(title = "C端客户信息", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody ParkCustomer parkCustomer)
    {
        return toAjax(parkCustomerService.insertParkCustomer(parkCustomer));
    }

    /**
     * 修改C端客户信息
     */
    @PreAuthorize("@ss.hasPermi('parking:customer:edit')")
    @Log(title = "C端客户信息", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody ParkCustomer parkCustomer)
    {
        return toAjax(parkCustomerService.updateParkCustomer(parkCustomer));
    }

    /**
     * 删除C端客户信息
     */
    @PreAuthorize("@ss.hasPermi('parking:customer:remove')")
    @Log(title = "C端客户信息", businessType = BusinessType.DELETE)
	@DeleteMapping("/{customerIds}")
    public AjaxResult remove(@PathVariable Long[] customerIds)
    {
        return toAjax(parkCustomerService.deleteParkCustomerByCustomerIds(customerIds));
    }
}
