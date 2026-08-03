import request from '@/utils/request'
import qs from 'qs'

export function list(query) {
  return request({
    url: '/t/schedule/config/list',
    method: 'get',
    params: query
  })
}

export function getById(id) {
  return request({
    url: '/t/schedule/config/getById',
    method: 'post',
    data: qs.stringify({ id })
  })
}

export function save(data) {
  return request({
    url: '/t/schedule/config/save',
    method: 'post',
    data: qs.stringify(data)
  })
}

// 修改
export function update(data) {
  return request({
    url: '/t/schedule/config/update',
    method: 'post',
    data: qs.stringify(data)
  })
}

// 删除
export function deleteById(id) {
  return request({
    url: '/t/schedule/config/removeById',
    method: 'post',
    data: qs.stringify({ id })
  })
}

export function getScheduleConfig(visitType) {
  return request({
    url: '/t/schedule/config/getScheduleConfig',
    method: 'post',
    data: qs.stringify({ visitType })
  })
}
