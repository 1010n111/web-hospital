import request from '@/utils/request'
import qs from  'qs'

export function list(query) {
  return request({
    url: '/t/patient/list',
    method: 'get',
    params: query
  })
}
