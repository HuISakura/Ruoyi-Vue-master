package com.ruoyi.parking.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import jakarta.annotation.Resource;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.parking.mapper.ParkRecordMapper;
import com.ruoyi.parking.domain.ParkRecord;
import com.ruoyi.parking.service.IParkRecordService;

/**
 * 进出记录Service业务层处理
 * 
 * @author ruoyi
 * @date 2026-03-16
 */
@Service
public class ParkRecordServiceImpl implements IParkRecordService 
{
    @Resource
    private ParkRecordMapper parkRecordMapper;

    /**
     * 查询进出记录
     * 
     * @param recordId 进出记录主键
     * @return 进出记录
     */
    @Override
    public ParkRecord selectParkRecordByRecordId(Long recordId)
    {
        return parkRecordMapper.selectParkRecordByRecordId(recordId);
    }

    /**
     * 查询进出记录列表
     * 
     * @param parkRecord 进出记录
     * @return 进出记录
     */
    @Override
    public List<ParkRecord> selectParkRecordList(ParkRecord parkRecord)
    {
        return parkRecordMapper.selectParkRecordList(parkRecord);
    }

    /**
     * 新增进出记录
     * 
     * @param parkRecord 进出记录
     * @return 结果
     */
    @Override
    public int insertParkRecord(ParkRecord parkRecord)
    {
        parkRecord.setCreateTime(DateUtils.getNowDate());
        return parkRecordMapper.insertParkRecord(parkRecord);
    }

    /**
     * 修改进出记录
     * 
     * @param parkRecord 进出记录
     * @return 结果
     */
    @Override
    public int updateParkRecord(ParkRecord parkRecord)
    {
        parkRecord.setUpdateTime(DateUtils.getNowDate());
        return parkRecordMapper.updateParkRecord(parkRecord);
    }

    /**
     * 批量删除进出记录
     * 
     * @param recordIds 需要删除的进出记录主键
     * @return 结果
     */
    @Override
    public int deleteParkRecordByRecordIds(Long[] recordIds)
    {
        return parkRecordMapper.deleteParkRecordByRecordIds(recordIds);
    }

    /**
     * 删除进出记录信息
     * 
     * @param recordId 进出记录主键
     * @return 结果
     */
    @Override
    public int deleteParkRecordByRecordId(Long recordId)
    {
        return parkRecordMapper.deleteParkRecordByRecordId(recordId);
    }
}
