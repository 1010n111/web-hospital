import request from '@/utils/request'
import qs from  'qs'
// 查询角色列表
export function list(query) {
  return request({
    url: '/t/user/list',
    method: 'get',
    params: query
  })
}
