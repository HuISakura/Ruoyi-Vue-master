package com.ruoyi.parking.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.parking.mapper.ParkShiftMapper;
import com.ruoyi.parking.domain.ParkShift;
import com.ruoyi.parking.service.IParkShiftService;

/**
 * 班次信息Service业务层处理
 * 
 * @author ruoyi
 * @date 2026-03-19
 */
@Service
public class ParkShiftServiceImpl implements IParkShiftService 
{
    @Autowired
    private ParkShiftMapper parkShiftMapper;

    /**
     * 查询班次信息
     * 
     * @param shiftId 班次信息主键
     * @return 班次信息
     */
    @Override
    public ParkShift selectParkShiftByShiftId(Long shiftId)
    {
        return parkShiftMapper.selectParkShiftByShiftId(shiftId);
    }

    /**
     * 查询班次信息列表
     * 
     * @param parkShift 班次信息
     * @return 班次信息
     */
    @Override
    public List<ParkShift> selectParkShiftList(ParkShift parkShift)
    {
        return parkShiftMapper.selectParkShiftList(parkShift);
    }

    /**
     * 新增班次信息
     * 
     * @param parkShift 班次信息
     * @return 结果
     */
    @Override
    public int insertParkShift(ParkShift parkShift)
    {
        parkShift.setCreateTime(DateUtils.getNowDate());
        return parkShiftMapper.insertParkShift(parkShift);
    }

    /**
     * 修改班次信息
     * 
     * @param parkShift 班次信息
     * @return 结果
     */
    @Override
    public int updateParkShift(ParkShift parkShift)
    {
        parkShift.setUpdateTime(DateUtils.getNowDate());
        return parkShiftMapper.updateParkShift(parkShift);
    }

    /**
     * 批量删除班次信息
     * 
     * @param shiftIds 需要删除的班次信息主键
     * @return 结果
     */
    @Override
    public int deleteParkShiftByShiftIds(Long[] shiftIds)
    {
        return parkShiftMapper.deleteParkShiftByShiftIds(shiftIds);
    }

    /**
     * 删除班次信息信息
     * 
     * @param shiftId 班次信息主键
     * @return 结果
     */
    @Override
    public int deleteParkShiftByShiftId(Long shiftId)
    {
        return parkShiftMapper.deleteParkShiftByShiftId(shiftId);
    }
}
