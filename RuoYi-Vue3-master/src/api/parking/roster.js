import request from '@/utils/request'

// 查询黑白名单列表
export function listRoster(query) {
  return request({
    url: '/parking/roster/list',
    method: 'get',
    params: query
  })
}

// 查询黑白名单详细
export function getRoster(rosterId) {
  return request({
    url: '/parking/roster/' + rosterId,
    method: 'get'
  })
}

// 新增黑白名单
export function addRoster(data) {
  return request({
    url: '/parking/roster',
    method: 'post',
    data: data
  })
}

// 修改黑白名单
export function updateRoster(data) {
  return request({
    url: '/parking/roster',
    method: 'put',
    data: data
  })
}

// 删除黑白名单
export function delRoster(rosterId) {
  return request({
    url: '/parking/roster/' + rosterId,
    method: 'delete'
  })
}
