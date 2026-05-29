package com.cyl.wms.service;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.Arrays;
import java.util.List;
import java.time.LocalDate;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.cyl.wms.domain.query.NursingHomeAppointmentQuery;
import com.github.pagehelper.PageHelper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Pageable;
import org.apache.commons.lang3.StringUtils;
import org.springframework.stereotype.Service;
import com.cyl.wms.mapper.NursingHomeAppointmentMapper;
import com.cyl.wms.domain.NursingHomeAppointment;

/**
 * 养老院用户预约表Service业务层处理
 *
 *
 * @author zcc
 */
@Service
public class NursingHomeAppointmentService {
    @Autowired
    private NursingHomeAppointmentMapper nursingHomeAppointmentMapper;

    /**
     * 查询养老院用户预约表
     *
     * @param appointmentId 养老院用户预约表主键
     * @return 养老院用户预约表
     */
    public NursingHomeAppointment selectByAppointmentId(Integer appointmentId) {
        return nursingHomeAppointmentMapper.selectById(appointmentId);
    }

    /**
     * 查询养老院用户预约表列表
     *
     * @param query 查询条件
     * @param page 分页条件
     * @return 养老院用户预约表
     */
    public List<NursingHomeAppointment> selectList(NursingHomeAppointmentQuery query, Pageable page) {
        if (page != null) {
            PageHelper.startPage(page.getPageNumber() + 1, page.getPageSize());
        }
        QueryWrapper<NursingHomeAppointment> qw = new QueryWrapper<>();
        qw.eq("del_flag",0);
        String bookerNameLike = query.getBookerNameLike();
        if (!StringUtils.isEmpty(bookerNameLike)) {
            qw.like("booker_name", bookerNameLike);
        }
        String bookerPhone = query.getBookerPhone();
        if (!StringUtils.isEmpty(bookerPhone)) {
            qw.eq("booker_phone", bookerPhone);
        }
        String bookerIdCard = query.getBookerIdCard();
        if (!StringUtils.isEmpty(bookerIdCard)) {
            qw.eq("booker_id_card", bookerIdCard);
        }
        String elderNameLike = query.getElderNameLike();
        if (!StringUtils.isEmpty(elderNameLike)) {
            qw.like("elder_name", elderNameLike);
        }
        String elderGender = query.getElderGender();
        if (!StringUtils.isEmpty(elderGender)) {
            qw.eq("elder_gender", elderGender);
        }
        Integer elderAge = query.getElderAge();
        if (elderAge != null) {
            qw.eq("elder_age", elderAge);
        }
        String elderIdCard = query.getElderIdCard();
        if (!StringUtils.isEmpty(elderIdCard)) {
            qw.eq("elder_id_card", elderIdCard);
        }
        Integer serviceType = query.getServiceType();
        if (serviceType != null) {
            qw.eq("service_type", serviceType);
        }
        LocalDate appointmentDate = query.getAppointmentDate();
        if (appointmentDate != null) {
            qw.eq("appointment_date", appointmentDate);
        }
        String appointmentTimeSlot = query.getAppointmentTimeSlot();
        if (!StringUtils.isEmpty(appointmentTimeSlot)) {
            qw.eq("appointment_time_slot", appointmentTimeSlot);
        }
        String appointmentStatus = query.getAppointmentStatus();
        if (!StringUtils.isEmpty(appointmentStatus)) {
            qw.eq("appointment_status", appointmentStatus);
        }
        String handlerNameLike = query.getHandlerNameLike();
        if (!StringUtils.isEmpty(handlerNameLike)) {
            qw.like("handler_name", handlerNameLike);
        }
        LocalDateTime handleTime = query.getHandleTime();
        if (handleTime != null) {
            qw.eq("handle_time", handleTime);
        }
        return nursingHomeAppointmentMapper.selectList(qw);
    }

    /**
     * 新增养老院用户预约表
     *
     * @param nursingHomeAppointment 养老院用户预约表
     * @return 结果
     */
    public int insert(NursingHomeAppointment nursingHomeAppointment) {
        nursingHomeAppointment.setDelFlag(0);
        nursingHomeAppointment.setCreateTime(LocalDateTime.now());
        return nursingHomeAppointmentMapper.insert(nursingHomeAppointment);
    }

    /**
     * 修改养老院用户预约表
     *
     * @param nursingHomeAppointment 养老院用户预约表
     * @return 结果
     */
    public int update(NursingHomeAppointment nursingHomeAppointment) {
        return nursingHomeAppointmentMapper.updateById(nursingHomeAppointment);
    }

    /**
     * 批量删除养老院用户预约表
     *
     * @param appointmentIds 需要删除的养老院用户预约表主键
     * @return 结果
     */
    public int deleteByAppointmentIds(Integer[] appointmentIds) {
        return nursingHomeAppointmentMapper.updateDelFlagByIds(appointmentIds);
    }

    /**
     * 删除养老院用户预约表信息
     *
     * @param appointmentId 养老院用户预约表主键
     * @return 结果
     */
    public int deleteByAppointmentId(Integer appointmentId) {
        Integer[] appointmentIds = {appointmentId};
        return nursingHomeAppointmentMapper.updateDelFlagByIds(appointmentIds);
    }
}
