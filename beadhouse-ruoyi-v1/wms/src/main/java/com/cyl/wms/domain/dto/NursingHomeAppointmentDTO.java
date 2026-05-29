package com.cyl.wms.domain.dto;

import java.time.LocalDate;
import java.time.LocalDateTime;
import lombok.Data;
/**
 * 养老院用户预约表 DTO 对象
 *
 * @author zcc
 */
@Data
public class NursingHomeAppointmentDTO {
    private Integer appointmentId;
    private String bookerName;
    private String bookerPhone;
    private String bookerIdCard;
    private String elderName;
    private String elderGender;
    private Integer elderAge;
    private String elderIdCard;
    private Integer serviceType;
    private LocalDate appointmentDate;
    private String appointmentTimeSlot;
    private String appointmentStatus;
    private String handlerName;
    private LocalDateTime handleTime;
    private String remark;
    private LocalDateTime createTime;
    private LocalDateTime updateTime;
}
