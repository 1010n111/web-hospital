import request from '@/utils/request'
import qs from 'qs'

export function today() {
  return request({
    url: '/home/today',
    method: 'get'
  })
}

export function regByDept() {
  return request({
    url: '/home/reg/dept',
    method: 'get'
  })
}

export function amountByKind() {
  return request({
    url: '/home/fee/kind',
    method: 'get'
  })
}

export function scheduleCountToday() {
  return request({
    url: '/home/today/schedule',
    method: 'get'
  })
}

export function outpatientCountToday() {
  return request({
    url: '/home/outpatient/dept',
    method: 'get'
  })
}
