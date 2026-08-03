import request from '@/utils/request'
import qs from  'qs'

// 查询医生列表
export function planlist(query) {
  return request({
    url: '/t/schedule/planlist',
    method: 'post',
    data: qs.stringify(query)
  })
}
//排班
export function save(data) {
  return request({
    url: '/t/schedule/save',
    method: 'post',
    data: qs.stringify(data)
  })
}
//复制排班
export function copy(data) {
  return request({
    url: '/t/schedule/copy',
    method: 'post',
    data: qs.stringify(data)
  })
}

export function getById(id) {
  return request({
    url: '/t/schedule/getById',
    method: 'post',
    data: qs.stringify({id})
  })
}

//撤销排班
export function revoke(scheduleId) {
  return request({
    url: '/t/schedule/revoke',
    method: 'post',
    data: qs.stringify({scheduleId})
  })
}

//停诊
export function stop(data) {
  return request({
    url: '/t/schedule/stop',
    method: 'post',
    data: qs.stringify(data)
  })
}

//替诊
export function replace(data) {
  return request({
    url: '/t/schedule/replace',
    method: 'post',
    data: qs.stringify(data)
  })
}
export function batchAddNum(data) {
  return request({
    url: '/t/schedule/batchAddNum',
    method: 'post',
    data: qs.stringify(data)
  })
}

//获取未排班日期
export function getNotScheduleDates(id) {
  return request({
    url: '/t/schedule/getNotScheduleDates',
    method: 'post',
    data: qs.stringify({id})
  })
}

export function getScheduleDetails(scheduleId) {
  return request({
    url: '/t/schedule/getScheduleDetails',
    method: 'post',
    data: qs.stringify({scheduleId})
  })
}

export function syncHisDoctorPlan() {
  return request({
    url: '/t/schedule/syncHisDoctorPlan',
    method: 'post',
    data: qs.stringify({})
  })
}
