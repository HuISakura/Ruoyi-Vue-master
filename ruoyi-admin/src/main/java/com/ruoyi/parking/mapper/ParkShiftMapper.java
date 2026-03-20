package com.ruoyi.parking.mapper;

import java.util.List;
import com.ruoyi.parking.domain.ParkShift;

/**
 * 班次信息Mapper接口
 * 
 * @author ruoyi
 * @date 2026-03-19
 */
public interface ParkShiftMapper 
{
    /**
     * 查询班次信息
     * 
     * @param shiftId 班次信息主键
     * @return 班次信息
     */
    public ParkShift selectParkShiftByShiftId(Long shiftId);

    /**
     * 查询班次信息列表
     * 
     * @param parkShift 班次信息
     * @return 班次信息集合
     */
    public List<ParkShift> selectParkShiftList(ParkShift parkShift);

    /**
     * 新增班次信息
     * 
     * @param parkShift 班次信息
     * @return 结果
     */
    public int insertParkShift(ParkShift parkShift);

    /**
     * 修改班次信息
     * 
     * @param parkShift 班次信息
     * @return 结果
     */
    public int updateParkShift(ParkShift parkShift);

    /**
     * 删除班次信息
     * 
     * @param shiftId 班次信息主键
     * @return 结果
     */
    public int deleteParkShiftByShiftId(Long shiftId);

    /**
     * 批量删除班次信息
     * 
     * @param shiftIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteParkShiftByShiftIds(Long[] shiftIds);
}
