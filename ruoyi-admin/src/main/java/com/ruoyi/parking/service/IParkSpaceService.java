package com.ruoyi.parking.service;

import java.util.List;
import com.ruoyi.parking.domain.ParkSpace;

/**
 * 车位管理Service接口
 * 
 * @author ruoyi
 * @date 2026-03-16
 */
public interface IParkSpaceService 
{
    /**
     * 查询车位管理
     * 
     * @param spaceId 车位管理主键
     * @return 车位管理
     */
    public ParkSpace selectParkSpaceBySpaceId(Long spaceId);

    /**
     * 查询车位管理列表
     * 
     * @param parkSpace 车位管理
     * @return 车位管理集合
     */
    public List<ParkSpace> selectParkSpaceList(ParkSpace parkSpace);

    /**
     * 新增车位管理
     * 
     * @param parkSpace 车位管理
     * @return 结果
     */
    public int insertParkSpace(ParkSpace parkSpace);

    /**
     * 修改车位管理
     * 
     * @param parkSpace 车位管理
     * @return 结果
     */
    public int updateParkSpace(ParkSpace parkSpace);

    /**
     * 批量删除车位管理
     * 
     * @param spaceIds 需要删除的车位管理主键集合
     * @return 结果
     */
    public int deleteParkSpaceBySpaceIds(Long[] spaceIds);

    /**
     * 删除车位管理信息
     * 
     * @param spaceId 车位管理主键
     * @return 结果
     */
    public int deleteParkSpaceBySpaceId(Long spaceId);
}
