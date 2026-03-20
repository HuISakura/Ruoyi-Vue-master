package com.ruoyi.parking.mapper;

import java.util.List;
import com.ruoyi.parking.domain.ParkRoster;

/**
 * 黑白名单Mapper接口
 * 
 * @author ruoyi
 * @date 2026-03-19
 */
public interface ParkRosterMapper 
{
    /**
     * 查询黑白名单
     * 
     * @param rosterId 黑白名单主键
     * @return 黑白名单
     */
    public ParkRoster selectParkRosterByRosterId(Long rosterId);

    /**
     * 查询黑白名单列表
     * 
     * @param parkRoster 黑白名单
     * @return 黑白名单集合
     */
    public List<ParkRoster> selectParkRosterList(ParkRoster parkRoster);

    /**
     * 新增黑白名单
     * 
     * @param parkRoster 黑白名单
     * @return 结果
     */
    public int insertParkRoster(ParkRoster parkRoster);

    /**
     * 修改黑白名单
     * 
     * @param parkRoster 黑白名单
     * @return 结果
     */
    public int updateParkRoster(ParkRoster parkRoster);

    /**
     * 删除黑白名单
     * 
     * @param rosterId 黑白名单主键
     * @return 结果
     */
    public int deleteParkRosterByRosterId(Long rosterId);

    /**
     * 批量删除黑白名单
     * 
     * @param rosterIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteParkRosterByRosterIds(Long[] rosterIds);
}
