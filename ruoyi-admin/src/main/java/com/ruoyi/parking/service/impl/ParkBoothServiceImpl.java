package com.ruoyi.parking.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.parking.mapper.ParkBoothMapper;
import com.ruoyi.parking.domain.ParkBooth;
import com.ruoyi.parking.service.IParkBoothService;

/**
 * 岗亭信息Service业务层处理
 * 
 * @author ruoyi
 * @date 2026-03-19
 */
@Service
public class ParkBoothServiceImpl implements IParkBoothService 
{
    @Autowired
    private ParkBoothMapper parkBoothMapper;

    /**
     * 查询岗亭信息
     * 
     * @param boothId 岗亭信息主键
     * @return 岗亭信息
     */
    @Override
    public ParkBooth selectParkBoothByBoothId(Long boothId)
    {
        return parkBoothMapper.selectParkBoothByBoothId(boothId);
    }

    /**
     * 查询岗亭信息列表
     * 
     * @param parkBooth 岗亭信息
     * @return 岗亭信息
     */
    @Override
    public List<ParkBooth> selectParkBoothList(ParkBooth parkBooth)
    {
        return parkBoothMapper.selectParkBoothList(parkBooth);
    }

    /**
     * 新增岗亭信息
     * 
     * @param parkBooth 岗亭信息
     * @return 结果
     */
    @Override
    public int insertParkBooth(ParkBooth parkBooth)
    {
        parkBooth.setCreateTime(DateUtils.getNowDate());
        return parkBoothMapper.insertParkBooth(parkBooth);
    }

    /**
     * 修改岗亭信息
     * 
     * @param parkBooth 岗亭信息
     * @return 结果
     */
    @Override
    public int updateParkBooth(ParkBooth parkBooth)
    {
        parkBooth.setUpdateTime(DateUtils.getNowDate());
        return parkBoothMapper.updateParkBooth(parkBooth);
    }

    /**
     * 批量删除岗亭信息
     * 
     * @param boothIds 需要删除的岗亭信息主键
     * @return 结果
     */
    @Override
    public int deleteParkBoothByBoothIds(Long[] boothIds)
    {
        return parkBoothMapper.deleteParkBoothByBoothIds(boothIds);
    }

    /**
     * 删除岗亭信息信息
     * 
     * @param boothId 岗亭信息主键
     * @return 结果
     */
    @Override
    public int deleteParkBoothByBoothId(Long boothId)
    {
        return parkBoothMapper.deleteParkBoothByBoothId(boothId);
    }
}
