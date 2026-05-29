package com.cyl.wms.controller;

import java.util.List;

import com.cyl.wms.domain.query.NursingHomeAppointmentQuery;
import com.cyl.wms.domain.vo.NursingHomeAppointmentVO;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Page;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.ruoyi.common.annotation.Log;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.enums.BusinessType;
import com.cyl.wms.convert.NursingHomeAppointmentConvert;
import com.cyl.wms.domain.NursingHomeAppointment;
import com.cyl.wms.service.NursingHomeAppointmentService;
import com.ruoyi.common.utils.poi.ExcelUtil;
/**
 * 养老院用户预约表Controller
 *
 * @author zcc
 * @date 2025-12-05
 */
@Api(description ="养老院用户预约表接口列表")
@RestController
@RequestMapping("/wms/nursingHomeAppointment")
public class NursingHomeAppointmentController extends BaseController {
    @Autowired
    private NursingHomeAppointmentService service;
    @Autowired
    private NursingHomeAppointmentConvert convert;

    @ApiOperation("查询养老院用户预约表列表")
    @PreAuthorize("@ss.hasPermi('wms:nursingHomeAppointment:list')")
    @PostMapping("/list")
    public ResponseEntity<Page<NursingHomeAppointment>> list(@RequestBody NursingHomeAppointmentQuery query, Pageable page) {
        List<NursingHomeAppointment> list = service.selectList(query, page);
        return ResponseEntity.ok(new PageImpl<>(list, page, ((com.github.pagehelper.Page)list).getTotal()));
    }

    @ApiOperation("导出养老院用户预约表列表")
    @PreAuthorize("@ss.hasPermi('wms:nursingHomeAppointment:export')")
    @Log(title = "养老院用户预约表", businessType = BusinessType.EXPORT)
    @GetMapping("/export")
    public ResponseEntity<String> export(NursingHomeAppointmentQuery query) {
        List<NursingHomeAppointment> list = service.selectList(query, null);
        ExcelUtil<NursingHomeAppointmentVO> util = new ExcelUtil<>(NursingHomeAppointmentVO.class);
        return ResponseEntity.ok(util.writeExcel(convert.dos2vos(list), "养老院用户预约表数据"));
    }

    @ApiOperation("获取养老院用户预约表详细信息")
    @PreAuthorize("@ss.hasPermi('wms:nursingHomeAppointment:query')")
    @GetMapping(value = "/{appointmentId}")
    public ResponseEntity<NursingHomeAppointment> getInfo(@PathVariable("appointmentId") Integer appointmentId) {
        return ResponseEntity.ok(service.selectByAppointmentId(appointmentId));
    }

    @ApiOperation("新增养老院用户预约表")
    @PreAuthorize("@ss.hasPermi('wms:nursingHomeAppointment:add')")
    @Log(title = "养老院用户预约表", businessType = BusinessType.INSERT)
    @PostMapping
    public ResponseEntity<Integer> add(@RequestBody NursingHomeAppointment nursingHomeAppointment) {
        return ResponseEntity.ok(service.insert(nursingHomeAppointment));
    }

    @ApiOperation("修改养老院用户预约表")
    @PreAuthorize("@ss.hasPermi('wms:nursingHomeAppointment:edit')")
    @Log(title = "养老院用户预约表", businessType = BusinessType.UPDATE)
    @PutMapping
    public ResponseEntity<Integer> edit(@RequestBody NursingHomeAppointment nursingHomeAppointment) {
        return ResponseEntity.ok(service.update(nursingHomeAppointment));
    }

    @ApiOperation("删除养老院用户预约表")
    @PreAuthorize("@ss.hasPermi('wms:nursingHomeAppointment:remove')")
    @Log(title = "养老院用户预约表", businessType = BusinessType.DELETE)
	@DeleteMapping("/{appointmentIds}")
    public ResponseEntity<Integer> remove(@PathVariable Integer[] appointmentIds) {
        return ResponseEntity.ok(service.deleteByAppointmentIds(appointmentIds));
    }
}
