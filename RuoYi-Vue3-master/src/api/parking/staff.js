import request from '@/utils/request'

// 查询停车场员工列表
export function listStaff(query) {
  return request({
    url: '/parking/staff/list',
    method: 'get',
    params: query
  })
}

// 查询停车场员工详细
export function getStaff(staffId) {
  return request({
    url: '/parking/staff/' + staffId,
    method: 'get'
  })
}

// 新增停车场员工
export function addStaff(data) {
  return request({
    url: '/parking/staff',
    method: 'post',
    data: data
  })
}

// 修改停车场员工
export function updateStaff(data) {
  return request({
    url: '/parking/staff',
    method: 'put',
    data: data
  })
}

// 删除停车场员工
export function delStaff(staffId) {
  return request({
    url: '/parking/staff/' + staffId,
    method: 'delete'
  })
}
