import request from '@/utils/request'
import qs from  'qs'

export function list(query) {
  return request({
    url: '/t/schedule/replace/list',
    method: 'post',
    data: qs.stringify(query)
  })
}
