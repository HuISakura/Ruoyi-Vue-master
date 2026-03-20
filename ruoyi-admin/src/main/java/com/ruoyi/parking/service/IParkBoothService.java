package com.ruoyi.parking.service;

import java.util.List;
import com.ruoyi.parking.domain.ParkBooth;

/**
 * 岗亭信息Service接口
 * 
 * @author ruoyi
 * @date 2026-03-19
 */
public interface IParkBoothService 
{
    /**
     * 查询岗亭信息
     * 
     * @param boothId 岗亭信息主键
     * @return 岗亭信息
     */
    public ParkBooth selectParkBoothByBoothId(Long boothId);

    /**
     * 查询岗亭信息列表
     * 
     * @param parkBooth 岗亭信息
     * @return 岗亭信息集合
     */
    public List<ParkBooth> selectParkBoothList(ParkBooth parkBooth);

    /**
     * 新增岗亭信息
     * 
     * @param parkBooth 岗亭信息
     * @return 结果
     */
    public int insertParkBooth(ParkBooth parkBooth);

    /**
     * 修改岗亭信息
     * 
     * @param parkBooth 岗亭信息
     * @return 结果
     */
    public int updateParkBooth(ParkBooth parkBooth);

    /**
     * 批量删除岗亭信息
     * 
     * @param boothIds 需要删除的岗亭信息主键集合
     * @return 结果
     */
    public int deleteParkBoothByBoothIds(Long[] boothIds);

    /**
     * 删除岗亭信息信息
     * 
     * @param boothId 岗亭信息主键
     * @return 结果
     */
    public int deleteParkBoothByBoothId(Long boothId);
}
