import request from '@/utils/request'

// 查询客户基础信息列表
export function listCustomer(query) {
  return request({
    url: '/sell/customer/list',
    method: 'get',
    params: query
  })
}

// 查询客户基础信息详细
export function getCustomer(customerId) {
  return request({
    url: '/sell/customer/' + customerId,
    method: 'get'
  })
}

// 新增客户基础信息
export function addCustomer(data) {
  return request({
    url: '/sell/customer',
    method: 'post',
    data: data
  })
}

// 修改客户基础信息
export function updateCustomer(data) {
  return request({
    url: '/sell/customer',
    method: 'put',
    data: data
  })
}

// 删除客户基础信息
export function delCustomer(customerId) {
  return request({
    url: '/sell/customer/' + customerId,
    method: 'delete'
  })
}
