import request from '@/utils/request'
import qs from  'qs'

// 查询医生列表
export function list(query) {
  return request({
    url: '/t/doctor/list',
    method: 'get',
    params: query
  })
}

export function update(data) {
  return request({
    url: '/t/doctor/update',
    method: 'post',
    data: qs.stringify(data)
  })
}

export function syncHis() {
  return request({
    url: '/t/doctor/syncHis',
    method: 'post'
  })
}

export function changeStatus(id, status) {
  return request({
    url: '/t/doctor/changeStatus',
    method: 'post',
    data: qs.stringify({ id,status })
  })
}

export function getDeptOptions() {
  return request({
    url: '/t/doctor/getDeptOptions',
    method: 'get'
  })
}

export function getDeptDoctors(hisDeptId) {
  return request({
    url: '/t/doctor/getDeptDoctors',
    method: 'post',
    data: qs.stringify( { hisDeptId })
  })
}
