import request from '@/utils/request'
import qs from 'qs'

export function list(query) {
  return request({
    url: '/t/order/list',
    method: 'get',
    params: query
  })
}

export function refundList(query) {
  return request({
    url: '/t/order/refundList',
    method: 'get',
    params: query
  })
}
