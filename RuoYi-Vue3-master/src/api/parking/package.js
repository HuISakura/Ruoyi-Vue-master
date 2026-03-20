import request from '@/utils/request'

// 查询停车套餐规则列表
export function listPackage(query) {
  return request({
    url: '/parking/package/list',
    method: 'get',
    params: query
  })
}

// 查询停车套餐规则详细
export function getPackage(packageId) {
  return request({
    url: '/parking/package/' + packageId,
    method: 'get'
  })
}

// 新增停车套餐规则
export function addPackage(data) {
  return request({
    url: '/parking/package',
    method: 'post',
    data: data
  })
}

// 修改停车套餐规则
export function updatePackage(data) {
  return request({
    url: '/parking/package',
    method: 'put',
    data: data
  })
}

// 删除停车套餐规则
export function delPackage(packageId) {
  return request({
    url: '/parking/package/' + packageId,
    method: 'delete'
  })
}
