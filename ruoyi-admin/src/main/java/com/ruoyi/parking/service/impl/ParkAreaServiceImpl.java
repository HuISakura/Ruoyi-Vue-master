package com.ruoyi.parking.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import jakarta.annotation.Resource;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.parking.mapper.ParkAreaMapper;
import com.ruoyi.parking.domain.ParkArea;
import com.ruoyi.parking.service.IParkAreaService;

/**
 * 区域管理Service业务层处理
 * 
 * @author ruoyi
 * @date 2026-03-16
 */
@Service
public class ParkAreaServiceImpl implements IParkAreaService 
{
    @Resource
    private ParkAreaMapper parkAreaMapper;

    /**
     * 查询区域管理
     * 
     * @param areaId 区域管理主键
     * @return 区域管理
     */
    @Override
    public ParkArea selectParkAreaByAreaId(Long areaId)
    {
        return parkAreaMapper.selectParkAreaByAreaId(areaId);
    }

    /**
     * 查询区域管理列表
     * 
     * @param parkArea 区域管理
     * @return 区域管理
     */
    @Override
    public List<ParkArea> selectParkAreaList(ParkArea parkArea)
    {
        return parkAreaMapper.selectParkAreaList(parkArea);
    }

    /**
     * 新增区域管理
     * 
     * @param parkArea 区域管理
     * @return 结果
     */
    @Override
    public int insertParkArea(ParkArea parkArea)
    {
        parkArea.setCreateTime(DateUtils.getNowDate());
        return parkAreaMapper.insertParkArea(parkArea);
    }

    /**
     * 修改区域管理
     * 
     * @param parkArea 区域管理
     * @return 结果
     */
    @Override
    public int updateParkArea(ParkArea parkArea)
    {
        parkArea.setUpdateTime(DateUtils.getNowDate());
        return parkAreaMapper.updateParkArea(parkArea);
    }

    /**
     * 批量删除区域管理
     * 
     * @param areaIds 需要删除的区域管理主键
     * @return 结果
     */
    @Override
    public int deleteParkAreaByAreaIds(Long[] areaIds)
    {
        return parkAreaMapper.deleteParkAreaByAreaIds(areaIds);
    }

    /**
     * 删除区域管理信息
     * 
     * @param areaId 区域管理主键
     * @return 结果
     */
    @Override
    public int deleteParkAreaByAreaId(Long areaId)
    {
        return parkAreaMapper.deleteParkAreaByAreaId(areaId);
    }
}
