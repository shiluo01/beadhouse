<template>
  <div class="app-container nursing-appointment-page">
    <el-form :model="queryParams" ref="queryForm" :inline="formInline" v-show="showSearch" :label-width="formLabelWidth" size="medium" class="ry_form">
      <el-form-item label="预约人姓名" prop="bookerName">
        <el-input
          v-model.trim="queryParams.bookerName"
          placeholder="请输入预约人姓名"
          clearable
          size="small"
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="预约人联系电话" prop="bookerPhone">
        <el-input
          v-model.trim="queryParams.bookerPhone"
          placeholder="请输入预约人联系电话"
          clearable
          size="small"
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="预约人身份证号" prop="bookerIdCard">
        <el-input
          v-model.trim="queryParams.bookerIdCard"
          placeholder="请输入预约人身份证号"
          clearable
          size="small"
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="老人姓名" prop="elderName">
        <el-input
          v-model.trim="queryParams.elderName"
          placeholder="请输入老人姓名"
          clearable
          size="small"
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="老人年龄" prop="elderAge">
        <el-input
          v-model.trim="queryParams.elderAge"
          placeholder="请输入老人年龄"
          clearable
          size="small"
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="老人身份证号" prop="elderIdCard">
        <el-input
          v-model.trim="queryParams.elderIdCard"
          placeholder="请输入老人身份证号"
          clearable
          size="small"
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <template v-if="showMoreCondition">
      <el-form-item label="预约服务类型" prop="serviceType">
        <el-input
          v-model.trim="queryParams.serviceType"
          placeholder="请输入预约服务类型"
          clearable
          size="small"
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="预约服务日期" prop="appointmentDate">
        <el-date-picker
            clearable
            size="small"
            v-model="queryParams.appointmentDate"
            type="datetime"
            value-format="yyyy-MM-dd"
            placeholder="选择预约服务日期">
        </el-date-picker>
      </el-form-item>
      <el-form-item label="预约服务时段" prop="appointmentTimeSlot">
        <el-input
          v-model.trim="queryParams.appointmentTimeSlot"
          placeholder="请输入预约服务时段"
          clearable
          size="small"
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="预约状态" prop="appointmentStatus">
        <el-select v-model="queryParams.appointmentStatus" placeholder="请选择预约状态" clearable size="small">
              <el-option label="请选择字典生成" value="" />
        </el-select>
      </el-form-item>
      <el-form-item label="受理人" prop="handlerName">
        <el-input
          v-model.trim="queryParams.handlerName"
          placeholder="请输入受理人"
          clearable
          size="small"
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="受理时间" prop="handleTime">
        <el-date-picker
            clearable
            size="small"
            v-model="queryParams.handleTime"
            type="datetime"
            value-format="yyyy-MM-ddTHH:mm:ss"
            placeholder="选择受理时间">
        </el-date-picker>
      </el-form-item>
    </template>
      <el-form-item class="flex_one tr">
        <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
        <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
        <el-button :icon="showMoreCondition ? 'el-icon-arrow-up' : 'el-icon-arrow-down'" size="mini" @click="showMoreCondition = !showMoreCondition">{{showMoreCondition ? '收起条件' : '展开条件'}}</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button
          type="primary"
          plain
          icon="el-icon-plus"
          size="mini"
          @click="handleAdd"
          v-hasPermi="['wms:NursingHomeAppointment:add']"
        >新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="success"
          plain
          icon="el-icon-edit"
          size="mini"
          :disabled="single"
          @click="handleUpdate"
          v-hasPermi="['wms:NursingHomeAppointment:edit']"
        >修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="danger"
          plain
          icon="el-icon-delete"
          size="mini"
          :disabled="multiple"
          @click="handleDelete"
          v-hasPermi="['wms:NursingHomeAppointment:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="el-icon-download"
          size="mini"
          :loading="exportLoading"
          @click="handleExport"
          v-hasPermi="['wms:NursingHomeAppointment:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList" :columns="columns"></right-toolbar>
    </el-row>

    <WmsTable v-loading="loading" :data="NursingHomeAppointmentList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="预约人姓名" align="center" prop="bookerName" v-if="columns[0].visible"/>
      <el-table-column label="预约人联系电话" align="center" prop="bookerPhone" class-name="mobile-hide-col" v-if="columns[1].visible"/>
      <el-table-column label="预约人身份证号" align="center" prop="bookerIdCard" class-name="mobile-hide-col" v-if="columns[2].visible"/>
      <el-table-column label="老人姓名" align="center" prop="elderName" v-if="columns[3].visible"/>
      <el-table-column label="老人性别" align="center" prop="elderGender" class-name="mobile-hide-col" v-if="columns[4].visible"/>
      <el-table-column label="老人年龄" align="center" prop="elderAge" class-name="mobile-hide-col" v-if="columns[5].visible"/>
      <el-table-column label="老人身份证号" align="center" prop="elderIdCard" class-name="mobile-hide-col" v-if="columns[6].visible"/>
      <el-table-column label="预约服务类型" align="center" prop="serviceType" class-name="mobile-hide-col" v-if="columns[7].visible"/>
      <el-table-column label="预约服务日期" align="center" prop="appointmentDate" width="180" v-if="columns[8].visible">
        <template slot-scope="scope">
            <span>{{ parseTime(scope.row.appointmentDate, '{y}-{m}-{d}')}}</span>
        </template>
      </el-table-column>
      <el-table-column label="预约服务时段" align="center" prop="appointmentTimeSlot" class-name="mobile-hide-col" v-if="columns[9].visible"/>
      <el-table-column label="预约状态" align="center" prop="appointmentStatus" class-name="mobile-hide-col" v-if="columns[10].visible"/>
      <el-table-column label="受理人" align="center" prop="handlerName" class-name="mobile-hide-col" v-if="columns[11].visible"/>
      <el-table-column label="受理时间" align="center" prop="handleTime" width="180" class-name="mobile-hide-col" v-if="columns[12].visible">
        <template slot-scope="scope">
            <span>{{ parseTime(scope.row.handleTime, '')}}</span>
        </template>
      </el-table-column>
      <el-table-column label="备注" align="center" prop="remark" class-name="mobile-hide-col" v-if="columns[13].visible"/>
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['wms:NursingHomeAppointment:edit']"
          >修改</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['wms:NursingHomeAppointment:remove']"
          >删除</el-button>
        </template>
      </el-table-column>
    </WmsTable>

    <pagination
      v-show="total>0"
      :total="total"
      :page.sync="queryParams.pageNum"
      :limit.sync="queryParams.pageSize"
      @pagination="getList"
    />

    <!-- 添加或修改养老院用户预约表对话框 -->
    <el-dialog :title="title" :visible.sync="open" :width="dialogWidth" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="108px" inline class="dialog-form-two">
        <el-form-item label="预约人姓名" prop="bookerName">
          <el-input v-model.trim="form.bookerName" placeholder="请输入预约人姓名" />
        </el-form-item>
        <el-form-item label="预约人联系电话" prop="bookerPhone">
          <el-input v-model.trim="form.bookerPhone" placeholder="请输入预约人联系电话" />
        </el-form-item>
        <el-form-item label="预约人身份证号" prop="bookerIdCard">
          <el-input v-model.trim="form.bookerIdCard" placeholder="请输入预约人身份证号" />
        </el-form-item>
        <el-form-item label="老人姓名" prop="elderName">
          <el-input v-model.trim="form.elderName" placeholder="请输入老人姓名" />
        </el-form-item>
        <el-form-item label="老人年龄" prop="elderAge">
          <el-input v-model.trim="form.elderAge" placeholder="请输入老人年龄" />
        </el-form-item>
        <el-form-item label="老人身份证号" prop="elderIdCard">
          <el-input v-model.trim="form.elderIdCard" placeholder="请输入老人身份证号" />
        </el-form-item>
        <el-form-item label="预约服务类型" prop="serviceType">
          <el-input v-model.trim="form.serviceType" placeholder="请输入预约服务类型" />
        </el-form-item>
        <el-form-item label="预约服务日期" prop="appointmentDate">
          <el-date-picker clearable size="small"
                        v-model="form.appointmentDate"
                        type="date"
                        value-format="yyyy-MM-dd"
                        placeholder="选择预约服务日期">
          </el-date-picker>
        </el-form-item>
        <el-form-item label="预约服务时段" prop="appointmentTimeSlot">
          <el-input v-model.trim="form.appointmentTimeSlot" placeholder="请输入预约服务时段" />
        </el-form-item>
        <el-form-item label="预约状态">
          <el-radio-group v-model="form.appointmentStatus">
            <el-radio label="1">请选择字典生成</el-radio>
          </el-radio-group>
        </el-form-item>
        <el-form-item label="受理人" prop="handlerName">
          <el-input v-model.trim="form.handlerName" placeholder="请输入受理人" />
        </el-form-item>
        <el-form-item label="受理时间" prop="handleTime">
          <el-date-picker clearable size="small"
                        v-model="form.handleTime"
                        type="datetime"
                        value-format="yyyy-MM-ddTHH:mm:ss"
                        placeholder="选择受理时间">
          </el-date-picker>
        </el-form-item>
        <el-form-item label="备注" prop="remark">
          <el-input v-model="form.remark" type="textarea" placeholder="请输入内容" />
        </el-form-item>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitForm">确 定</el-button>
        <el-button @click="cancel">取 消</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import { listNursingHomeAppointment, getNursingHomeAppointment, delNursingHomeAppointment, addNursingHomeAppointment, updateNursingHomeAppointment, exportNursingHomeAppointment } from "@/api/wms/nursingHomeAppointment";

export default {
  name: "NursingHomeAppointment",
  data() {
    return {
      // 遮罩层
      loading: true,
      // 导出遮罩层
      exportLoading: false,
      // 选中数组
      ids: [],
      // 非单个禁用
      single: true,
      // 非多个禁用
      multiple: true,
      // 显示搜索条件
      showSearch: true,
      // 总条数
      total: 0,
      // 养老院用户预约表表格数据
      NursingHomeAppointmentList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,
      // window width for responsive
      windowWidth: window.innerWidth,
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        bookerName: null,
        bookerPhone: null,
        bookerIdCard: null,
        elderName: null,
        elderGender: null,
        elderAge: null,
        elderIdCard: null,
        serviceType: null,
        appointmentDate: null,
        appointmentTimeSlot: null,
        appointmentStatus: null,
        handlerName: null,
        handleTime: null,
      },
      // 表单参数
      form: {},
      // 表单校验
      rules: {
        bookerName: [
          { required: true, message: "预约人姓名不能为空", trigger: "blur" }
        ],
        bookerPhone: [
          { required: true, message: "预约人联系电话不能为空", trigger: "blur" }
        ],
        elderName: [
          { required: true, message: "老人姓名不能为空", trigger: "blur" }
        ],
        createTime: [
          { required: true, message: "记录创建时间不能为空", trigger: "blur" }
        ],
        updateTime: [
          { required: true, message: "记录更新时间不能为空", trigger: "blur" }
        ],
      },
      columns: [
            { key: 1, label: "预约人姓名（家属/本人）", visible:  true  },
            { key: 2, label: "预约人联系电话（必填，用于通知）", visible:  true  },
            { key: 3, label: "预约人身份证号（实名认证）", visible:  true  },
            { key: 4, label: "老人姓名", visible:  true  },
            { key: 5, label: "老人性别", visible:  true  },
            { key: 6, label: "老人年龄", visible:  true  },
            { key: 7, label: "老人身份证号（建档用）", visible:  true  },
            { key: 8, label: "预约服务类型", visible:  true  },
            { key: 9, label: "预约服务日期", visible:  true  },
            { key: 10, label: "预约服务时段（如：上午9:00-11:00）", visible:  false  },
            { key: 11, label: "预约状态", visible:  false  },
            { key: 12, label: "受理人（养老院工作人员）", visible:  false  },
            { key: 13, label: "受理时间", visible:  false  },
            { key: 14, label: "备注（如：老人需轮椅、特殊饮食要求等）", visible:  false  },
                     ],
      showMoreCondition: false
    };
  },
  computed: {
    isMobile() {
      return this.windowWidth <= 425;
    },
    dialogWidth() {
      return this.windowWidth <= 425 ? '95%' : '50%';
    },
    formInline() {
      return !this.isMobile;
    },
    formLabelWidth() {
      return this.windowWidth <= 425 ? '80px' : '100px';
    }
  },
  created() {
    this.getList();
  },
  mounted() {
    this.handleResize = () => {
      this.windowWidth = window.innerWidth;
    };
    window.addEventListener('resize', this.handleResize);
  },
  beforeDestroy() {
    if (this.handleResize) {
      window.removeEventListener('resize', this.handleResize);
    }
  },
  methods: {
    /** 查询养老院用户预约表列表 */
    getList() {
      this.loading = true;
      const {pageNum, pageSize} = this.queryParams;
      const query = {...this.queryParams, pageNum: undefined, pageSize: undefined};
      const pageReq = {page: pageNum - 1, size: pageSize};
      listNursingHomeAppointment(query, pageReq).then(response => {
        const { content, totalElements } = response
        this.NursingHomeAppointmentList = content;
        this.total = totalElements;
        this.loading = false;
      });
    },
    // 取消按钮
    cancel() {
      this.open = false;
      this.reset();
    },
    // 表单重置
    reset() {
      this.form = {
        appointmentId: null,
        bookerName: null,
        bookerPhone: null,
        bookerIdCard: null,
        elderName: null,
        elderGender: null,
        elderAge: null,
        elderIdCard: null,
        serviceType: null,
        appointmentDate: null,
        appointmentTimeSlot: null,
        appointmentStatus: "0",
        handlerName: null,
        handleTime: null,
        remark: null,
        createTime: null,
        updateTime: null,
      };
      this.resetForm("form");
    },
    /** 搜索按钮操作 */
    handleQuery() {
      this.queryParams.pageNum = 1;
      this.getList();
    },
    /** 重置按钮操作 */
    resetQuery() {
      this.resetForm("queryForm");
      this.handleQuery();
    },
    // 多选框选中数据
    handleSelectionChange(selection) {
      this.ids = selection.map(item => item.appointmentId)
      this.single = selection.length!==1
      this.multiple = !selection.length
    },
    /** 新增按钮操作 */
    handleAdd() {
      this.reset();
      this.open = true;
      this.title = "添加养老院用户预约表";
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset();
      const appointmentId = row.appointmentId || this.ids
      getNursingHomeAppointment(appointmentId).then(response => {
        this.form = response;
        this.open = true;
        this.title = "修改养老院用户预约表";
      });
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          if (this.form.appointmentId != null) {
            updateNursingHomeAppointment(this.form).then(response => {
              this.$modal.msgSuccess("修改成功");
              this.open = false;
              this.getList();
            });
          } else {
            addNursingHomeAppointment(this.form).then(response => {
              this.$modal.msgSuccess("新增成功");
              this.open = false;
              this.getList();
            });
          }
        }
      });
    },
    /** 删除按钮操作 */
    handleDelete(row) {
      const appointmentIds = row.appointmentId || this.ids;
      this.$modal.confirm('是否确认删除养老院用户预约表编号为"' + appointmentIds + '"的数据项？').then(function() {
        return delNursingHomeAppointment(appointmentIds);
      }).then(() => {
        this.getList();
        this.$modal.msgSuccess("删除成功");
      }).catch(() => {});
    },
    /** 导出按钮操作 */
    handleExport() {
      const queryParams = this.queryParams;
      this.$modal.confirm('是否确认导出所有养老院用户预约表数据项？').then(() => {
        this.exportLoading = true;
        return exportNursingHomeAppointment(queryParams);
      }).then(response => {
        this.$download.download(response);
        this.exportLoading = false;
      }).catch(() => {});
    }
  }
};
</script>
<style>
/* ==================== 基础样式 ==================== */
.nursing-appointment-page .ry_form .el-form-item {
  margin-bottom: 18px;
}

.nursing-appointment-page .mb8 {
  margin-bottom: 8px;
}

/* ==================== 平板端 768px 以下 ==================== */
@media (max-width: 768px) {
  .nursing-appointment-page .ry_form .el-form-item {
    margin-bottom: 14px;
  }
  
  .nursing-appointment-page .ry_form .el-form-item__label {
    font-size: 13px;
  }
}

/* ==================== 移动端 425px 及以下 ==================== */
@media (max-width: 425px) {
  /* --- 页面容器 --- */
  .nursing-appointment-page {
    padding: 8px !important;
  }
  
  .nursing-appointment-page .el-card__body {
    padding: 10px 8px !important;
  }

  /* --- 搜索表单：纵向堆叠 --- */
  .nursing-appointment-page .ry_form {
    width: 100%;
  }
  
  .nursing-appointment-page .ry_form .el-form-item {
    display: flex;
    flex-direction: column;
    width: 100% !important;
    margin-bottom: 12px;
    margin-right: 0 !important;
  }
  
  .nursing-appointment-page .ry_form .el-form-item__label {
    float: none !important;
    display: block !important;
    text-align: left !important;
    width: auto !important;
    padding-bottom: 4px;
    font-size: 12px;
    line-height: 1.4;
  }
  
  .nursing-appointment-page .ry_form .el-form-item__content {
    margin-left: 0 !important;
    width: 100% !important;
  }
  
  .nursing-appointment-page .ry_form .el-form-item__content .el-input,
  .nursing-appointment-page .ry_form .el-form-item__content .el-select,
  .nursing-appointment-page .ry_form .el-form-item__content .el-date-editor {
    width: 100% !important;
  }

  /* --- 搜索/重置/展开按钮 --- */
  .nursing-appointment-page .ry_form .flex_one {
    display: flex !important;
    flex-wrap: wrap;
    gap: 8px;
    width: 100% !important;
    justify-content: flex-start;
  }
  
  .nursing-appointment-page .ry_form .flex_one .el-button--mini {
    padding: 6px 12px;
    font-size: 12px;
    margin-left: 0 !important;
  }

  /* --- 输入框/选择框缩小 --- */
  .nursing-appointment-page .el-input__inner {
    font-size: 12px !important;
    height: 34px !important;
    line-height: 34px !important;
  }
  
  .nursing-appointment-page .el-input__icon {
    line-height: 34px !important;
  }

  /* --- 操作按钮行 --- */
  .nursing-appointment-page .mb8.el-row {
    display: flex;
    flex-wrap: wrap;
    gap: 6px;
    margin-bottom: 10px;
    margin-left: 0 !important;
    margin-right: 0 !important;
  }
  
  .nursing-appointment-page .mb8.el-row .el-col {
    flex: 0 0 auto;
    width: auto !important;
  }
  
  .nursing-appointment-page .mb8 .el-button--mini {
    padding: 6px 10px !important;
    font-size: 12px !important;
    border-radius: 4px !important;
  }
  
  /* right-toolbar 对齐 */
  .nursing-appointment-page .mb8 .el-col:last-child {
    margin-left: auto;
  }

  /* --- 表格容器 --- */
  .nursing-appointment-page .el-table {
    font-size: 12px !important;
    width: 100% !important;
  }
  
  /* 表格横向滚动 */
  .nursing-appointment-page .el-table__body-wrapper {
    overflow-x: auto;
    -webkit-overflow-scrolling: touch;
  }
  
  .nursing-appointment-page .el-table th {
    padding: 7px 0 !important;
    font-size: 11px !important;
  }
  
  .nursing-appointment-page .el-table td {
    padding: 7px 4px !important;
    font-size: 11px !important;
  }
  
  .nursing-appointment-page .el-table .cell {
    padding: 0 4px !important;
    line-height: 1.4 !important;
    white-space: nowrap;
  }

  /* --- 移动端隐藏非核心列 --- */
  .nursing-appointment-page .mobile-hide-col {
    display: none !important;
  }
  
  /* 复选框列缩小 */
  .nursing-appointment-page .el-table-column--selection .cell {
    padding: 0 2px !important;
  }

  /* --- 操作列按钮 --- */
  .nursing-appointment-page .el-table .el-button--mini.el-button--text {
    padding: 4px 6px !important;
    font-size: 11px !important;
  }

  /* --- 分页 --- */
  .nursing-appointment-page .pagination-container {
    padding: 10px 4px !important;
  }
  
  .nursing-appointment-page .el-pagination {
    display: flex;
    justify-content: center;
    flex-wrap: wrap;
    white-space: normal;
  }
  
  .nursing-appointment-page .el-pagination button,
  .nursing-appointment-page .el-pagination .el-pager li {
    min-width: 28px !important;
    height: 28px !important;
    line-height: 28px !important;
    font-size: 12px !important;
  }
  
  .nursing-appointment-page .el-pagination .el-pagination__jump,
  .nursing-appointment-page .el-pagination__sizes {
    display: none !important;
  }

  /* --- 对话框 --- */
  .nursing-appointment-page .el-dialog {
    border-radius: 12px !important;
    max-height: 90vh;
  }
  
  .nursing-appointment-page .el-dialog__header {
    padding: 14px 16px 10px !important;
  }
  
  .nursing-appointment-page .el-dialog__title {
    font-size: 15px !important;
  }
  
  .nursing-appointment-page .el-dialog__body {
    padding: 16px 12px !important;
    max-height: calc(90vh - 120px);
    overflow-y: auto;
  }
  
  .nursing-appointment-page .el-dialog__footer {
    padding: 10px 12px 14px !important;
  }

  /* --- 对话框表单：inline 改为纵向 --- */
  .nursing-appointment-page .dialog-form-two .el-form-item {
    display: block !important;
    width: 100% !important;
    margin-bottom: 14px !important;
  }
  
  .nursing-appointment-page .dialog-form-two .el-form-item__label {
    float: none !important;
    display: block !important;
    text-align: left !important;
    padding-bottom: 4px !important;
    line-height: 1.4 !important;
    width: auto !important;
    font-size: 12px;
  }
  
  .nursing-appointment-page .dialog-form-two .el-form-item__content {
    margin-left: 0 !important;
    display: block !important;
  }
  
  .nursing-appointment-page .dialog-form-two .el-input,
  .nursing-appointment-page .dialog-form-two .el-select,
  .nursing-appointment-page .dialog-form-two .el-date-editor {
    width: 100% !important;
  }
  
  /* textarea 单独处理 */
  .nursing-appointment-page .dialog-form-two .el-textarea__inner {
    font-size: 12px;
  }

  /* --- 对话框按钮 --- */
  .nursing-appointment-page .dialog-footer {
    text-align: right;
  }
  
  .nursing-appointment-page .dialog-footer .el-button {
    padding: 8px 18px !important;
    font-size: 13px !important;
    margin-left: 8px;
  }

  /* --- 确认框 --- */
  .nursing-appointment-page .el-message-box {
    width: 90% !important;
  }

  /* --- 日期选择器弹窗 --- */
  .el-picker-panel {
    max-width: 95vw;
    left: 50% !important;
    transform: translateX(-50%);
  }
  
  .el-date-picker .el-picker-panel__content {
    width: auto;
  }

  /* --- 空白状态 --- */
  .nursing-appointment-page .el-empty {
    padding: 30px 0 !important;
  }
  
  .nursing-appointment-page .el-empty__image {
    width: 60px !important;
    height: 60px !important;
  }
  
  .nursing-appointment-page .el-empty__description p {
    font-size: 12px !important;
  }
}

/* ==================== 超小屏 375px 及以下 ==================== */
@media (max-width: 375px) {
  .nursing-appointment-page {
    padding: 6px !important;
  }
  
  .nursing-appointment-page .ry_form .el-form-item {
    margin-bottom: 10px;
  }
  
  .nursing-appointment-page .el-table th,
  .nursing-appointment-page .el-table td {
    font-size: 10px !important;
    padding: 5px 2px !important;
  }
  
  .nursing-appointment-page .el-table .cell {
    padding: 0 2px !important;
  }
  
  .nursing-appointment-page .mb8 .el-button--mini {
    padding: 5px 8px !important;
    font-size: 11px !important;
  }
  
  .nursing-appointment-page .el-input__inner {
    font-size: 11px !important;
    height: 32px !important;
    line-height: 32px !important;
  }
  
  .nursing-appointment-page .el-table .el-button--mini.el-button--text {
    padding: 3px 5px !important;
    font-size: 10px !important;
  }
  
  .nursing-appointment-page .ry_form .el-form-item__label {
    font-size: 11px;
  }
}
</style>
