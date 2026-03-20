import request from '@/utils/request'

// 查询员工排班列表
export function listSchedule(query) {
  return request({
    url: '/parking/schedule/list',
    method: 'get',
    params: query
  })
}

// 查询员工排班详细
export function getSchedule(scheduleId) {
  return request({
    url: '/parking/schedule/' + scheduleId,
    method: 'get'
  })
}

// 新增员工排班
export function addSchedule(data) {
  return request({
    url: '/parking/schedule',
    method: 'post',
    data: data
  })
}

// 修改员工排班
export function updateSchedule(data) {
  return request({
    url: '/parking/schedule',
    method: 'put',
    data: data
  })
}

// 删除员工排班
export function delSchedule(scheduleId) {
  return request({
    url: '/parking/schedule/' + scheduleId,
    method: 'delete'
  })
}
