<template>
  <el-dialog
    :title="title"
    :visible.sync="open"
    width="800px"
    append-to-body
  >
    <el-form ref="form" :model="form" :rules="rules" label-width="80px">
      <el-form-item label="仓库" prop="warehouseId">
        <el-select
          v-model="form.warehouseId"
          placeholder="请选择仓库"
          clearable
          style="width: 100%"
          @change="handleWarehouseChange"
        >
          <el-option
            v-for="item in warehouseList"
            :key="item.id"
            :label="item.name"
            :value="item.id"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="库区" prop="areaId">
        <el-select
          v-model="form.areaId"
          placeholder="请先选择仓库"
          clearable
          style="width: 100%"
          :disabled="!form.warehouseId"
        >
          <el-option
            v-for="item in areaList"
            :key="item.id"
            :label="item.name"
            :value="item.id"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="货架" prop="rackId">
        <el-select
          v-model="form.rackId"
          placeholder="请先选择库区"
          clearable
          style="width: 100%"
          :disabled="!form.areaId"
        >
          <el-option
            v-for="item in rackList"
            :key="item.id"
            :label="item.name"
            :value="item.id"
          />
        </el-select>
      </el-form-item>
    </el-form>
    <div slot="footer" class="dialog-footer">
      <el-button type="primary" @click="submitForm">确 定</el-button>
      <el-button @click="cancel">取 消</el-button>
    </div>
  </el-dialog>
</template>

<script>
import { listWarehouse } from "@/api/wms/warehouse";
import { listArea } from "@/api/wms/area";
import { listRack } from "@/api/wms/rack";

export default {
  name: "BatchWarehouseDialog",
  props: {
    open: {
      type: Boolean,
      default: false,
    },
    title: {
      type: String,
      default: "批量设置仓库",
    },
  },
  data() {
    return {
      // 表单参数
      form: {},
      // 表单校验
      rules: {
        warehouseId: [
          { required: true, message: "仓库不能为空", trigger: "blur" }
        ],
        areaId: [
          { required: true, message: "库区不能为空", trigger: "blur" }
        ],
        rackId: [
          { required: true, message: "货架不能为空", trigger: "blur" }
        ]
      },
      warehouseList: [],
      areaList: [],
      rackList: [],
    };
  },
  watch: {
    open(val) {
      if (val) {
        this.reset();
        this.getWarehouseList();
      }
    },
  },
  methods: {
    // 获取仓库列表
    getWarehouseList() {
      listWarehouse().then(response => {
        this.warehouseList = response;
      });
    },
    // 仓库变更
    handleWarehouseChange(warehouseId) {
      this.form.areaId = null;
      this.form.rackId = null;
      this.areaList = [];
      this.rackList = [];
      
      if (warehouseId) {
        listArea({ warehouseId }).then(response => {
          this.areaList = response;
        });
      }
    },
    // 库区变更
    handleAreaChange(areaId) {
      this.form.rackId = null;
      this.rackList = [];
      
      if (areaId) {
        listRack({ areaId }).then(response => {
          this.rackList = response;
        });
      }
    },
    // 取消按钮
    cancel() {
      this.$emit("update:open", false);
    },
    // 提交表单
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          this.$emit("submit", this.form);
          this.cancel();
        }
      });
    },
    // 表单重置
    reset() {
      this.form = {
        warehouseId: null,
        areaId: null,
        rackId: null
      };
      this.areaList = [];
      this.rackList = [];
      this.$nextTick(() => {
        this.$refs["form"].resetFields();
      });
    }
  }
};
</script>

<style scoped>
.dialog-footer {
  text-align: right;
}
</style>