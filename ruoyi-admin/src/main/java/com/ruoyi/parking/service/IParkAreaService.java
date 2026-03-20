package com.ruoyi.parking.service;

import java.util.List;
import com.ruoyi.parking.domain.ParkArea;

/**
 * 区域管理Service接口
 * 
 * @author ruoyi
 * @date 2026-03-16
 */
public interface IParkAreaService 
{
    /**
     * 查询区域管理
     * 
     * @param areaId 区域管理主键
     * @return 区域管理
     */
    public ParkArea selectParkAreaByAreaId(Long areaId);

    /**
     * 查询区域管理列表
     * 
     * @param parkArea 区域管理
     * @return 区域管理集合
     */
    public List<ParkArea> selectParkAreaList(ParkArea parkArea);

    /**
     * 新增区域管理
     * 
     * @param parkArea 区域管理
     * @return 结果
     */
    public int insertParkArea(ParkArea parkArea);

    /**
     * 修改区域管理
     * 
     * @param parkArea 区域管理
     * @return 结果
     */
    public int updateParkArea(ParkArea parkArea);

    /**
     * 批量删除区域管理
     * 
     * @param areaIds 需要删除的区域管理主键集合
     * @return 结果
     */
    public int deleteParkAreaByAreaIds(Long[] areaIds);

    /**
     * 删除区域管理信息
     * 
     * @param areaId 区域管理主键
     * @return 结果
     */
    public int deleteParkAreaByAreaId(Long areaId);
}
