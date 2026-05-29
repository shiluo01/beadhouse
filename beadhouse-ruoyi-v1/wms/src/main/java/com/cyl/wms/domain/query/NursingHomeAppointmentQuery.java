package com.cyl.wms.domain.query;

import java.time.LocalDate;
import java.time.LocalDateTime;
import lombok.Data;
import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;

/**
 * 养老院用户预约表 查询 对象
 *
 * @author zcc
 */
@ApiModel(description="养老院用户预约表 查询 对象")
@Data
public class NursingHomeAppointmentQuery {
    @ApiModelProperty("预约人姓名（家属/本人） 精确匹配")
    private String bookerNameLike;

    @ApiModelProperty("预约人联系电话（必填，用于通知） 精确匹配")
    private String bookerPhone;

    @ApiModelProperty("预约人身份证号（实名认证） 精确匹配")
    private String bookerIdCard;

    @ApiModelProperty("老人姓名 精确匹配")
    private String elderNameLike;

    @ApiModelProperty("老人性别 精确匹配")
    private String elderGender;

    @ApiModelProperty("老人年龄 精确匹配")
    private Integer elderAge;

    @ApiModelProperty("老人身份证号（建档用） 精确匹配")
    private String elderIdCard;

    @ApiModelProperty("预约服务类型 精确匹配")
    private Integer serviceType;

    @ApiModelProperty("预约服务日期 精确匹配")
    private LocalDate appointmentDate;

    @ApiModelProperty("预约服务时段（如：上午9:00-11:00） 精确匹配")
    private String appointmentTimeSlot;

    @ApiModelProperty("预约状态 精确匹配")
    private String appointmentStatus;

    @ApiModelProperty("受理人（养老院工作人员） 精确匹配")
    private String handlerNameLike;

    @ApiModelProperty("受理时间 精确匹配")
    private LocalDateTime handleTime;

}
