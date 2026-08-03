import request from '@/utils/request'
import qs from 'qs'

// 查询菜单列表
export function list(query) {
  return request({
    url: '/t/hospital/list',
    method: 'get',
    params: query
  })
}

export function getById(id) {
  console.log('getById id:' + id)
  return request({
    url: '/t/hospital/getById',
    method: 'post',
    data: qs.stringify({ id })
  })
}

// 新增菜单
export function save(data) {
  return request({
    url: '/t/hospital/save',
    method: 'post',
    headers: {
      'Content-Type': 'application/json;charset=utf-8'
    },
    data
  })
}

// 修改菜单
export function update(data) {
  return request({
    url: '/t/hospital/update',
    method: 'post',
    headers: {
      'Content-Type': 'application/json;charset=utf-8'
    },
    data
  })
}

// 删除菜单
export function deleteById(id) {
  return request({
    url: '/t/hospital/removeById/',
    method: 'post',
    data: qs.stringify({ id })
  })
}
