import request from '@/utils/request'

// 查询车位管理列表
export function listSpace(query) {
  return request({
    url: '/parking/space/list',
    method: 'get',
    params: query
  })
}

// 查询车位管理详细
export function getSpace(spaceId) {
  return request({
    url: '/parking/space/' + spaceId,
    method: 'get'
  })
}

// 新增车位管理
export function addSpace(data) {
  return request({
    url: '/parking/space',
    method: 'post',
    data: data
  })
}

// 修改车位管理
export function updateSpace(data) {
  return request({
    url: '/parking/space',
    method: 'put',
    data: data
  })
}

// 删除车位管理
export function delSpace(spaceId) {
  return request({
    url: '/parking/space/' + spaceId,
    method: 'delete'
  })
}
