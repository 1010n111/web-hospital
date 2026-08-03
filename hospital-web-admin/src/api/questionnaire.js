import request from '@/utils/request'
import qs from 'qs'

// 查询菜单列表
export function list(query) {
  return request({
    url: '/t/questionnaire/list',
    method: 'get',
    params: query
  })
}

export function getById(id) {
  return request({
    url: '/t/questionnaire/getById',
    method: 'post',
    data: qs.stringify({ id })
  })
}

// 新增
export function save(data) {
  return request({
    url: '/t/questionnaire/save',
    method: 'post',
    data: qs.stringify(data)
  })
}

// 修改
export function update(data) {
  return request({
    url: '/t/questionnaire/update',
    method: 'post',
    data: qs.stringify(data)
  })
}

// 删除
export function deleteById(id) {
  return request({
    url: '/t/questionnaire/removeById/',
    method: 'post',
    data: qs.stringify({ id })
  })
}

export  function  getItems(id) {
  return request({
    url: '/t/questionnaire/getItems',
    method: 'post',
    data: qs.stringify({ id })
  })
}

export function saveItems(data) {
  return request({
    url: '/t/questionnaire/saveItems',
    method: 'post',
    data: qs.stringify(data)
  })
}
