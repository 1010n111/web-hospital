import request from '@/utils/request'
import qs from  'qs'
// 查询角色列表
export function list(query) {
  return request({
    url: '/t/department/list',
    method: 'get',
    params: query
  })
}

export function update(data) {
  return request({
    url: '/t/department/update',
    method: 'post',
    data: qs.stringify(data)
  })
}

//查询门诊科室
export function getOutpatientDepts() {
  return request({
    url: '/t/department/getOutpatientDepts',
    method: 'get'
  })
}

export function syncHis() {
  return request({
    url: '/t/department/syncHis',
    method: 'post'
  })
}
