package com.ruoyi.parking.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import jakarta.annotation.Resource;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.parking.mapper.ParkSpaceMapper;
import com.ruoyi.parking.domain.ParkSpace;
import com.ruoyi.parking.service.IParkSpaceService;

/**
 * 车位管理Service业务层处理
 * 
 * @author ruoyi
 * @date 2026-03-16
 */
@Service
public class ParkSpaceServiceImpl implements IParkSpaceService 
{
    @Resource
    private ParkSpaceMapper parkSpaceMapper;

    /**
     * 查询车位管理
     * 
     * @param spaceId 车位管理主键
     * @return 车位管理
     */
    @Override
    public ParkSpace selectParkSpaceBySpaceId(Long spaceId)
    {
        return parkSpaceMapper.selectParkSpaceBySpaceId(spaceId);
    }

    /**
     * 查询车位管理列表
     * 
     * @param parkSpace 车位管理
     * @return 车位管理
     */
    @Override
    public List<ParkSpace> selectParkSpaceList(ParkSpace parkSpace)
    {
        return parkSpaceMapper.selectParkSpaceList(parkSpace);
    }

    /**
     * 新增车位管理
     * 
     * @param parkSpace 车位管理
     * @return 结果
     */
    @Override
    public int insertParkSpace(ParkSpace parkSpace)
    {
        parkSpace.setCreateTime(DateUtils.getNowDate());
        return parkSpaceMapper.insertParkSpace(parkSpace);
    }

    /**
     * 修改车位管理
     * 
     * @param parkSpace 车位管理
     * @return 结果
     */
    @Override
    public int updateParkSpace(ParkSpace parkSpace)
    {
        parkSpace.setUpdateTime(DateUtils.getNowDate());
        return parkSpaceMapper.updateParkSpace(parkSpace);
    }

    /**
     * 批量删除车位管理
     * 
     * @param spaceIds 需要删除的车位管理主键
     * @return 结果
     */
    @Override
    public int deleteParkSpaceBySpaceIds(Long[] spaceIds)
    {
        return parkSpaceMapper.deleteParkSpaceBySpaceIds(spaceIds);
    }

    /**
     * 删除车位管理信息
     * 
     * @param spaceId 车位管理主键
     * @return 结果
     */
    @Override
    public int deleteParkSpaceBySpaceId(Long spaceId)
    {
        return parkSpaceMapper.deleteParkSpaceBySpaceId(spaceId);
    }
}
