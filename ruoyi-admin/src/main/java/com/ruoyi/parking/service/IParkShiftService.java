package com.ruoyi.parking.service;

import java.util.List;
import com.ruoyi.parking.domain.ParkShift;

/**
 * 班次信息Service接口
 * 
 * @author ruoyi
 * @date 2026-03-19
 */
public interface IParkShiftService 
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
     * 批量删除班次信息
     * 
     * @param shiftIds 需要删除的班次信息主键集合
     * @return 结果
     */
    public int deleteParkShiftByShiftIds(Long[] shiftIds);

    /**
     * 删除班次信息信息
     * 
     * @param shiftId 班次信息主键
     * @return 结果
     */
    public int deleteParkShiftByShiftId(Long shiftId);
}
