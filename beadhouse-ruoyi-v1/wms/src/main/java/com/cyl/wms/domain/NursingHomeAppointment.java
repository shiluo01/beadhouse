package com.cyl.wms.domain;

import java.time.LocalDate;
import java.time.LocalDateTime;
import com.ruoyi.common.annotation.Excel;
import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;
import com.baomidou.mybatisplus.annotation.TableName;
/**
 * 养老院用户预约表对象 nursing_home_appointment
 * 
 * @author zcc
 */
@ApiModel(description="养老院用户预约表对象")
@Data
@TableName("nursing_home_appointment")
public class NursingHomeAppointment {
    private static final long serialVersionUID = 1L;

    @ApiModelProperty("预约主键ID")
    private Integer appointmentId;

    @ApiModelProperty("预约人姓名（家属/本人）")
    @Excel(name = "预约人姓名", readConverterExp = "家=属/本人")
    private String bookerName;

    @ApiModelProperty("预约人联系电话（必填，用于通知）")
    @Excel(name = "预约人联系电话", readConverterExp = "必=填，用于通知")
    private String bookerPhone;

    @ApiModelProperty("预约人身份证号（实名认证）")
    @Excel(name = "预约人身份证号", readConverterExp = "实=名认证")
    private String bookerIdCard;

    @ApiModelProperty("老人姓名")
    @Excel(name = "老人姓名")
    private String elderName;

    @ApiModelProperty("老人性别")
    @Excel(name = "老人性别")
    private String elderGender;

    @ApiModelProperty("老人年龄")
    @Excel(name = "老人年龄")
    private Integer elderAge;

    @ApiModelProperty("老人身份证号（建档用）")
    @Excel(name = "老人身份证号", readConverterExp = "建=档用")
    private String elderIdCard;

    @ApiModelProperty("预约服务类型")
    @Excel(name = "预约服务类型")
    private Integer serviceType;

    @ApiModelProperty("预约服务日期")
    @Excel(name = "预约服务日期", width = 30, dateFormat = "yyyy-MM-dd")
    private LocalDate appointmentDate;

    @ApiModelProperty("预约服务时段（如：上午9:00-11:00）")
    @Excel(name = "预约服务时段", readConverterExp = "如=：上午9:00-11:00")
    private String appointmentTimeSlot;

    @ApiModelProperty("预约状态")
    @Excel(name = "预约状态")
    private String appointmentStatus;

    @ApiModelProperty("受理人（养老院工作人员）")
    @Excel(name = "受理人", readConverterExp = "养=老院工作人员")
    private String handlerName;

    @ApiModelProperty("受理时间")
    @Excel(name = "受理时间", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
    private LocalDateTime handleTime;

    @ApiModelProperty("备注（如：老人需轮椅、特殊饮食要求等）")
    @Excel(name = "备注", readConverterExp = "如=：老人需轮椅、特殊饮食要求等")
    private String remark;

    @ApiModelProperty("记录创建时间")
    private LocalDateTime createTime;

    @ApiModelProperty("记录更新时间")
    private LocalDateTime updateTime;

    @ApiModelProperty("删除标志（0-未删除，1-已删除）")
    private Integer delFlag;

}
