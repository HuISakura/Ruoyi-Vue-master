package com.ruoyi.parking.service;

import java.util.List;
import com.ruoyi.parking.domain.ParkVipPackage;

/**
 * 停车套餐规则Service接口
 * 
 * @author ruoyi
 * @date 2026-03-19
 */
public interface IParkVipPackageService 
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
     * 批量删除停车套餐规则
     * 
     * @param packageIds 需要删除的停车套餐规则主键集合
     * @return 结果
     */
    public int deleteParkVipPackageByPackageIds(Long[] packageIds);

    /**
     * 删除停车套餐规则信息
     * 
     * @param packageId 停车套餐规则主键
     * @return 结果
     */
    public int deleteParkVipPackageByPackageId(Long packageId);
}
