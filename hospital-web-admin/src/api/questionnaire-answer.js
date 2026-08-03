import request from '@/utils/request'

// 查询菜单列表
export function list(query) {
  return request({
    url: '/t/questionnaire/answer/list',
    method: 'get',
    params: query
  })
}
