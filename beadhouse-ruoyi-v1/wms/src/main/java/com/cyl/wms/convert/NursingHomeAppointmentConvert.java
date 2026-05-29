package com.cyl.wms.convert;

import com.cyl.wms.domain.dto.NursingHomeAppointmentDTO;
import com.cyl.wms.domain.vo.NursingHomeAppointmentVO;
import org.mapstruct.Mapper;
import com.cyl.wms.domain.NursingHomeAppointment;
import java.util.List;
/**
 * 养老院用户预约表  DO <=> DTO <=> VO / BO / Query
 *
 * @author zcc
 */
@Mapper(componentModel = "spring")
public interface NursingHomeAppointmentConvert  {

    /**
     * @param source DO
     * @return DTO
     */
    NursingHomeAppointmentDTO do2dto(NursingHomeAppointment source);

    /**
     * @param source DTO
     * @return DO
     */
    NursingHomeAppointment dto2do(NursingHomeAppointmentDTO source);

    List<NursingHomeAppointmentVO> dos2vos(List<NursingHomeAppointment> list);
}
