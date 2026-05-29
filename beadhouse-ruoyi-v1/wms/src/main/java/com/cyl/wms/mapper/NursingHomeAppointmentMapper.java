package com.cyl.wms.mapper;

import java.util.List;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import com.cyl.wms.domain.NursingHomeAppointment;

/**
 * 养老院用户预约表Mapper接口
 * 
 * @author zcc
 */
@Mapper
public interface NursingHomeAppointmentMapper extends BaseMapper<NursingHomeAppointment> {
    /**
     * 查询养老院用户预约表列表
     *
     * @param nursingHomeAppointment 养老院用户预约表
     * @return 养老院用户预约表集合
     */
    List<NursingHomeAppointment> selectByEntity(NursingHomeAppointment nursingHomeAppointment);

    /**
     * 批量软删除
     * @param ids
     * @return
    */
    int updateDelFlagByIds(@Param("ids") Integer[] ids);
}
