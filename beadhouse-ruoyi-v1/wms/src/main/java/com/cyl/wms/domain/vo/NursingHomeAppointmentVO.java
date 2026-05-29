package com.cyl.wms.domain.vo;

import java.time.LocalDate;
import java.time.LocalDateTime;
import com.ruoyi.common.annotation.Excel;
import com.fasterxml.jackson.annotation.JsonFormat;
import lombok.Data;
/**
 * 养老院用户预约表 数据视图对象
 * 
 * @author zcc
 */
@Data
public class NursingHomeAppointmentVO  {
   /** 预约主键ID */
    private Integer appointmentId;
   /** 预约人姓名（家属/本人） */
    @Excel(name = "预约人姓名", readConverterExp = "家=属/本人")
    private String bookerName;
   /** 预约人联系电话（必填，用于通知） */
    @Excel(name = "预约人联系电话", readConverterExp = "必=填，用于通知")
    private String bookerPhone;
   /** 预约人身份证号（实名认证） */
    @Excel(name = "预约人身份证号", readConverterExp = "实=名认证")
    private String bookerIdCard;
   /** 老人姓名 */
    @Excel(name = "老人姓名")
    private String elderName;
   /** 老人性别 */
    @Excel(name = "老人性别")
    private String elderGender;
   /** 老人年龄 */
    @Excel(name = "老人年龄")
    private Integer elderAge;
   /** 老人身份证号（建档用） */
    @Excel(name = "老人身份证号", readConverterExp = "建=档用")
    private String elderIdCard;
   /** 预约服务类型 */
    @Excel(name = "预约服务类型")
    private String serviceType;
   /** 预约服务日期 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "预约服务日期", width = 30, dateFormat = "yyyy-MM-dd")
    private LocalDate appointmentDate;
   /** 预约服务时段（如：上午9:00-11:00） */
    @Excel(name = "预约服务时段", readConverterExp = "如=：上午9:00-11:00")
    private String appointmentTimeSlot;
   /** 预约状态 */
    @Excel(name = "预约状态")
    private String appointmentStatus;
   /** 受理人（养老院工作人员） */
    @Excel(name = "受理人", readConverterExp = "养=老院工作人员")
    private String handlerName;
   /** 受理时间 */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "受理时间", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
    private LocalDateTime handleTime;
   /** 备注（如：老人需轮椅、特殊饮食要求等） */
    @Excel(name = "备注", readConverterExp = "如=：老人需轮椅、特殊饮食要求等")
    private String remark;
   /** 记录创建时间 */
    private LocalDateTime createTime;
   /** 记录更新时间 */
    private LocalDateTime updateTime;
}
