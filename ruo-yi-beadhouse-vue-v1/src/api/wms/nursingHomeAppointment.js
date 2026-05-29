import request from '@/utils/request'

// 查询养老院用户预约表列表
export function listNursingHomeAppointment(query, pageReq) {
  return request({
    url: '/wms/nursingHomeAppointment/list',
    method: 'post',
    data: query,
    params: pageReq
  })
}

// 查询养老院用户预约表详细
export function getNursingHomeAppointment(appointmentId) {
  return request({
    url: '/wms/nursingHomeAppointment/' + appointmentId,
    method: 'get'
  })
}

// 新增养老院用户预约表
export function addNursingHomeAppointment(data) {
  return request({
    url: '/wms/nursingHomeAppointment',
    method: 'post',
    data: data
  })
}

// 修改养老院用户预约表
export function updateNursingHomeAppointment(data) {
  return request({
    url: '/wms/nursingHomeAppointment',
    method: 'put',
    data: data
  })
}

// 删除养老院用户预约表
export function delNursingHomeAppointment(appointmentId) {
  return request({
    url: '/wms/nursingHomeAppointment/' + appointmentId,
    method: 'delete'
  })
}

// 导出养老院用户预约表
export function exportNursingHomeAppointment(query) {
  return request({
    url: '/wms/nursingHomeAppointment/export',
    method: 'get',
    params: query
  })
}
