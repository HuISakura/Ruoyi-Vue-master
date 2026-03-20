package com.ruoyi.parking.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.parking.mapper.ParkRosterMapper;
import com.ruoyi.parking.domain.ParkRoster;
import com.ruoyi.parking.service.IParkRosterService;

/**
 * 黑白名单Service业务层处理
 * 
 * @author ruoyi
 * @date 2026-03-19
 */
@Service
public class ParkRosterServiceImpl implements IParkRosterService 
{
    @Autowired
    private ParkRosterMapper parkRosterMapper;

    /**
     * 查询黑白名单
     * 
     * @param rosterId 黑白名单主键
     * @return 黑白名单
     */
    @Override
    public ParkRoster selectParkRosterByRosterId(Long rosterId)
    {
        return parkRosterMapper.selectParkRosterByRosterId(rosterId);
    }

    /**
     * 查询黑白名单列表
     * 
     * @param parkRoster 黑白名单
     * @return 黑白名单
     */
    @Override
    public List<ParkRoster> selectParkRosterList(ParkRoster parkRoster)
    {
        return parkRosterMapper.selectParkRosterList(parkRoster);
    }

    /**
     * 新增黑白名单
     * 
     * @param parkRoster 黑白名单
     * @return 结果
     */
    @Override
    public int insertParkRoster(ParkRoster parkRoster)
    {
        parkRoster.setCreateTime(DateUtils.getNowDate());
        return parkRosterMapper.insertParkRoster(parkRoster);
    }

    /**
     * 修改黑白名单
     * 
     * @param parkRoster 黑白名单
     * @return 结果
     */
    @Override
    public int updateParkRoster(ParkRoster parkRoster)
    {
        parkRoster.setUpdateTime(DateUtils.getNowDate());
        return parkRosterMapper.updateParkRoster(parkRoster);
    }

    /**
     * 批量删除黑白名单
     * 
     * @param rosterIds 需要删除的黑白名单主键
     * @return 结果
     */
    @Override
    public int deleteParkRosterByRosterIds(Long[] rosterIds)
    {
        return parkRosterMapper.deleteParkRosterByRosterIds(rosterIds);
    }

    /**
     * 删除黑白名单信息
     * 
     * @param rosterId 黑白名单主键
     * @return 结果
     */
    @Override
    public int deleteParkRosterByRosterId(Long rosterId)
    {
        return parkRosterMapper.deleteParkRosterByRosterId(rosterId);
    }
}
