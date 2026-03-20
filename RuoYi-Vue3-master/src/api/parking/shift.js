import request from '@/utils/request'

// 查询班次信息列表
export function listShift(query) {
  return request({
    url: '/parking/shift/list',
    method: 'get',
    params: query
  })
}

// 查询班次信息详细
export function getShift(shiftId) {
  return request({
    url: '/parking/shift/' + shiftId,
    method: 'get'
  })
}

// 新增班次信息
export function addShift(data) {
  return request({
    url: '/parking/shift',
    method: 'post',
    data: data
  })
}

// 修改班次信息
export function updateShift(data) {
  return request({
    url: '/parking/shift',
    method: 'put',
    data: data
  })
}

// 删除班次信息
export function delShift(shiftId) {
  return request({
    url: '/parking/shift/' + shiftId,
    method: 'delete'
  })
}
