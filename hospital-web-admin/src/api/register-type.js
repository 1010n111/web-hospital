import request from '@/utils/request'


export function list(query) {
  return request({
    url: '/t/register-type/list',
    method: 'get',
    params: query
  })
}
export function getRegisterTypeOptions() {
  return request({
    url: '/t/register-type/getRegisterTypeOptions',
    method: 'get'
  })
}

export function syncHis() {
  return request({
    url: '/t/register-type/syncHis',
    method: 'post'
  })
}
