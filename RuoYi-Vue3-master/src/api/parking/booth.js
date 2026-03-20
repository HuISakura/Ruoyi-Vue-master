import request from '@/utils/request'

// 查询岗亭信息列表
export function listBooth(query) {
  return request({
    url: '/parking/booth/list',
    method: 'get',
    params: query
  })
}

// 查询岗亭信息详细
export function getBooth(boothId) {
  return request({
    url: '/parking/booth/' + boothId,
    method: 'get'
  })
}

// 新增岗亭信息
export function addBooth(data) {
  return request({
    url: '/parking/booth',
    method: 'post',
    data: data
  })
}

// 修改岗亭信息
export function updateBooth(data) {
  return request({
    url: '/parking/booth',
    method: 'put',
    data: data
  })
}

// 删除岗亭信息
export function delBooth(boothId) {
  return request({
    url: '/parking/booth/' + boothId,
    method: 'delete'
  })
}
