package com.ruoyi.parking.mapper;

import java.util.List;
import com.ruoyi.parking.domain.ParkVipPackage;

/**
 * 停车套餐规则Mapper接口
 * 
 * @author ruoyi
 * @date 2026-03-19
 */
public interface ParkVipPackageMapper 
{
    /**
     * 查询停车套餐规则
     * 
     * @param packageId 停车套餐规则主键
     * @return 停车套餐规则
     */
    public ParkVipPackage selectParkVipPackageByPackageId(Long packageId);

    /**
     * 查询停车套餐规则列表
     * 
     * @param parkVipPackage 停车套餐规则
     * @return 停车套餐规则集合
     */
    public List<ParkVipPackage> selectParkVipPackageList(ParkVipPackage parkVipPackage);

    /**
     * 新增停车套餐规则
     * 
     * @param parkVipPackage 停车套餐规则
     * @return 结果
     */
    public int insertParkVipPackage(ParkVipPackage parkVipPackage);

    /**
     * 修改停车套餐规则
     * 
     * @param parkVipPackage 停车套餐规则
     * @return 结果
     */
    public int updateParkVipPackage(ParkVipPackage parkVipPackage);

    /**
     * 删除停车套餐规则
     * 
     * @param packageId 停车套餐规则主键
     * @return 结果
     */
    public int deleteParkVipPackageByPackageId(Long packageId);

    /**
     * 批量删除停车套餐规则
     * 
     * @param packageIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteParkVipPackageByPackageIds(Long[] packageIds);
}
