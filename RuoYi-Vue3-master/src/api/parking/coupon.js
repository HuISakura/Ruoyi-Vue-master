import request from '@/utils/request'

// 查询停车优惠券列表
export function listCoupon(query) {
  return request({
    url: '/parking/coupon/list',
    method: 'get',
    params: query
  })
}

// 查询停车优惠券详细
export function getCoupon(couponId) {
  return request({
    url: '/parking/coupon/' + couponId,
    method: 'get'
  })
}

// 新增停车优惠券
export function addCoupon(data) {
  return request({
    url: '/parking/coupon',
    method: 'post',
    data: data
  })
}

// 修改停车优惠券
export function updateCoupon(data) {
  return request({
    url: '/parking/coupon',
    method: 'put',
    data: data
  })
}

// 删除停车优惠券
export function delCoupon(couponId) {
  return request({
    url: '/parking/coupon/' + couponId,
    method: 'delete'
  })
}
