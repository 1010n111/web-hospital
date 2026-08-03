import request from '@/utils/request'
import qs from 'qs'

export function list(query) {
  return request({
    url: '/t/information/list',
    method: 'get',
    params: query
  })
}

export function getById(id) {
  return request({
    url: '/t/information/getById',
    method: 'post',
    data: qs.stringify({ id })
  })
}

export function save(data) {
  return request({
    url: '/t/information/save',
    method: 'post',
    headers: {
      'Content-Type': 'application/json;charset=utf-8'
    },
    data
  })
}

// 修改
export function update(data) {
  return request({
    url: '/t/information/update',
    method: 'post',
    headers: {
      'Content-Type': 'application/json;charset=utf-8'
    },
    data
  })
}

// 删除
export function deleteById(id) {
  return request({
    url: '/t/information/removeById',
    method: 'post',
    data: qs.stringify({ id })
  })
}
