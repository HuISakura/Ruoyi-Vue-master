package com.ruoyi.parking.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.parking.mapper.ParkVipPackageMapper;
import com.ruoyi.parking.domain.ParkVipPackage;
import com.ruoyi.parking.service.IParkVipPackageService;

/**
 * 停车套餐规则Service业务层处理
 * 
 * @author ruoyi
 * @date 2026-03-19
 */
@Service
public class ParkVipPackageServiceImpl implements IParkVipPackageService 
{
    @Autowired
    private ParkVipPackageMapper parkVipPackageMapper;

    /**
     * 查询停车套餐规则
     * 
     * @param packageId 停车套餐规则主键
     * @return 停车套餐规则
     */
    @Override
    public ParkVipPackage selectParkVipPackageByPackageId(Long packageId)
    {
        return parkVipPackageMapper.selectParkVipPackageByPackageId(packageId);
    }

    /**
     * 查询停车套餐规则列表
     * 
     * @param parkVipPackage 停车套餐规则
     * @return 停车套餐规则
     */
    @Override
    public List<ParkVipPackage> selectParkVipPackageList(ParkVipPackage parkVipPackage)
    {
        return parkVipPackageMapper.selectParkVipPackageList(parkVipPackage);
    }

    /**
     * 新增停车套餐规则
     * 
     * @param parkVipPackage 停车套餐规则
     * @return 结果
     */
    @Override
    public int insertParkVipPackage(ParkVipPackage parkVipPackage)
    {
        parkVipPackage.setCreateTime(DateUtils.getNowDate());
        return parkVipPackageMapper.insertParkVipPackage(parkVipPackage);
    }

    /**
     * 修改停车套餐规则
     * 
     * @param parkVipPackage 停车套餐规则
     * @return 结果
     */
    @Override
    public int updateParkVipPackage(ParkVipPackage parkVipPackage)
    {
        parkVipPackage.setUpdateTime(DateUtils.getNowDate());
        return parkVipPackageMapper.updateParkVipPackage(parkVipPackage);
    }

    /**
     * 批量删除停车套餐规则
     * 
     * @param packageIds 需要删除的停车套餐规则主键
     * @return 结果
     */
    @Override
    public int deleteParkVipPackageByPackageIds(Long[] packageIds)
    {
        return parkVipPackageMapper.deleteParkVipPackageByPackageIds(packageIds);
    }

    /**
     * 删除停车套餐规则信息
     * 
     * @param packageId 停车套餐规则主键
     * @return 结果
     */
    @Override
    public int deleteParkVipPackageByPackageId(Long packageId)
    {
        return parkVipPackageMapper.deleteParkVipPackageByPackageId(packageId);
    }
}
