import request from '@/utils/request'

// 查询车辆管理列表
export function listVehicle(query) {
  return request({
    url: '/parking/vehicle/list',
    method: 'get',
    params: query
  })
}

// 查询车辆管理详细
export function getVehicle(vehicleId) {
  return request({
    url: '/parking/vehicle/' + vehicleId,
    method: 'get'
  })
}

// 新增车辆管理
export function addVehicle(data) {
  return request({
    url: '/parking/vehicle',
    method: 'post',
    data: data
  })
}

// 修改车辆管理
export function updateVehicle(data) {
  return request({
    url: '/parking/vehicle',
    method: 'put',
    data: data
  })
}

// 删除车辆管理
export function delVehicle(vehicleId) {
  return request({
    url: '/parking/vehicle/' + vehicleId,
    method: 'delete'
  })
}
