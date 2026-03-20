import request from '@/utils/request'

// 查询C端客户信息列表
export function listCustomer(query) {
  return request({
    url: '/parking/customer/list',
    method: 'get',
    params: query
  })
}

// 查询C端客户信息详细
export function getCustomer(customerId) {
  return request({
    url: '/parking/customer/' + customerId,
    method: 'get'
  })
}

// 新增C端客户信息
export function addCustomer(data) {
  return request({
    url: '/parking/customer',
    method: 'post',
    data: data
  })
}

// 修改C端客户信息
export function updateCustomer(data) {
  return request({
    url: '/parking/customer',
    method: 'put',
    data: data
  })
}

// 删除C端客户信息
export function delCustomer(customerId) {
  return request({
    url: '/parking/customer/' + customerId,
    method: 'delete'
  })
}
