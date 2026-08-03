import request from '@/utils/request'


export function list(query) {
  return request({
    url: '/t/refund-record/list',
    method: 'get',
    params: query
  })
}
