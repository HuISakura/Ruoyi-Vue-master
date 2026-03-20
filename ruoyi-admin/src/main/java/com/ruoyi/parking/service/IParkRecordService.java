package com.ruoyi.parking.service;

import java.util.List;
import com.ruoyi.parking.domain.ParkRecord;

/**
 * 进出记录Service接口
 * 
 * @author ruoyi
 * @date 2026-03-16
 */
public interface IParkRecordService 
{
    /**
     * 查询进出记录
     * 
     * @param recordId 进出记录主键
     * @return 进出记录
     */
    public ParkRecord selectParkRecordByRecordId(Long recordId);

    /**
     * 查询进出记录列表
     * 
     * @param parkRecord 进出记录
     * @return 进出记录集合
     */
    public List<ParkRecord> selectParkRecordList(ParkRecord parkRecord);

    /**
     * 新增进出记录
     * 
     * @param parkRecord 进出记录
     * @return 结果
     */
    public int insertParkRecord(ParkRecord parkRecord);

    /**
     * 修改进出记录
     * 
     * @param parkRecord 进出记录
     * @return 结果
     */
    public int updateParkRecord(ParkRecord parkRecord);

    /**
     * 批量删除进出记录
     * 
     * @param recordIds 需要删除的进出记录主键集合
     * @return 结果
     */
    public int deleteParkRecordByRecordIds(Long[] recordIds);

    /**
     * 删除进出记录信息
     * 
     * @param recordId 进出记录主键
     * @return 结果
     */
    public int deleteParkRecordByRecordId(Long recordId);
}
