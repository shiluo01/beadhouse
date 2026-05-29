<template xmlns="http://www.w3.org/1999/html">
  <div class="home-wrapper">
    <!-- 欢迎区域 -->
    <div class="welcome-section">
      <div class="welcome-content">
        <div class="welcome-text">
          <h2 class="greeting">{{ greetingText }}</h2>
          <h1 class="username">{{ name }}</h1>
          <p class="welcome-desc">今天是 {{ nowTime }}，祝您工作愉快</p>
        </div>
        <div class="welcome-decoration">
          <div class="deco-circle deco-1"></div>
          <div class="deco-circle deco-2"></div>
          <div class="deco-circle deco-3"></div>
          <svg class="welcome-svg" viewBox="0 0 200 140" xmlns="http://www.w3.org/2000/svg">
            <ellipse cx="100" cy="115" rx="85" ry="18" fill="rgba(255,255,255,0.15)"/>
            <rect x="65" y="28" width="70" height="82" rx="12" fill="rgba(255,255,255,0.25)"/>
            <rect x="72" y="38" width="22" height="22" rx="4" fill="rgba(255,255,255,0.4)"/>
            <rect x="106" y="38" width="22" height="22" rx="4" fill="rgba(255,255,255,0.4)"/>
            <rect x="72" y="72" width="56" height="6" rx="3" fill="rgba(255,255,255,0.35)"/>
            <rect x="72" y="84" width="56" height="14" rx="4" fill="rgba(255,255,255,0.3)"/>
            <circle cx="140" cy="65" r="8" fill="rgba(255,255,255,0.2)"/>
            <circle cx="155" cy="55" r="5" fill="rgba(255,255,255,0.15)"/>
            <circle cx="148" cy="48" r="3" fill="rgba(255,255,255,0.12)"/>
          </svg>
        </div>
      </div>
    </div>

    <!-- 统计卡片区域 -->
    <div class="stats-section">
      <h3 class="section-title">
        <span class="title-icon">◆</span> 数据概览
      </h3>

      <el-row :gutter="0" class="stats-grid">
        <!-- 生活仓库 -->
        <el-col :xs="12" :sm="8" :lg="4" class="stat-col">
          <div class="stat-card stat-card-blue" @click="handleGo('/warehouse')">
            <div class="stat-icon-box">
              <img src="@/assets/new icon/warehouse.png" alt="生活仓库" class="stat-icon-img" />
            </div>
            <div class="stat-info">
              <div class="stat-label">生活仓库</div>
              <count-to :start-val="0" :end-val="warehouseList.length" :duration="2000" class="stat-value" />
            </div>
            <div class="stat-badge">仓库</div>
          </div>
        </el-col>

        <!-- 护工 -->
        <el-col :xs="12" :sm="8" :lg="4" class="stat-col">
          <div class="stat-card stat-card-teal" @click="handleGo('/relation/supplier')">
            <div class="stat-icon-box">
              <svg-icon icon-class="peoples" class-name="stat-icon-svg" />
            </div>
            <div class="stat-info">
              <div class="stat-label">护工</div>
              <count-to :start-val="0" :end-val="supplierList.length" :duration="1800" class="stat-value" />
            </div>
            <div class="stat-badge">人员</div>
          </div>
        </el-col>

        <!-- 医生 -->
        <el-col :xs="12" :sm="8" :lg="4" class="stat-col">
          <div class="stat-card stat-card-green" @click="handleGo('/relation/carrier')">
            <div class="stat-icon-box">
              <img src="@/assets/new icon/doctor.png" alt="医生" class="stat-icon-img" />
            </div>
            <div class="stat-info">
              <div class="stat-label">医生</div>
              <count-to :start-val="0" :end-val="carrierList.length" :duration="1800" class="stat-value" />
            </div>
            <div class="stat-badge">医疗</div>
          </div>
        </el-col>

        <!-- 老人 -->
        <el-col :xs="12" :sm="8" :lg="4" class="stat-col">
          <div class="stat-card stat-card-orange" @click="handleGo('/relation/customer')">
            <div class="stat-icon-box">
              <img src="@/assets/new icon/old age.png" alt="老人" class="stat-icon-img" />
            </div>
            <div class="stat-info">
              <div class="stat-label">老人</div>
              <count-to :start-val="0" :end-val="customerList.length" :duration="2200" class="stat-value" />
            </div>
            <div class="stat-badge">长者</div>
          </div>
        </el-col>

        <!-- 健康预警 -->
        <el-col :xs="12" :sm="8" :lg="4" class="stat-col">
          <div class="stat-card stat-card-red" @click="goAnchor('warn')">
            <div class="stat-icon-box">
              <svg-icon icon-class="eye-open" class-name="stat-icon-svg" />
            </div>
            <div class="stat-info">
              <div class="stat-label">健康预警</div>
              <count-to :start-val="0" :end-val="totalWarn" :duration="2400" class="stat-value" />
            </div>
            <div class="stat-badge stat-badge-warn">预警</div>
          </div>
        </el-col>

        <!-- 用药提醒 -->
        <el-col :xs="12" :sm="8" :lg="4" class="stat-col">
          <div class="stat-card stat-card-purple" @click="goAnchor('expiry')">
            <div class="stat-icon-box">
              <img src="@/assets/new icon/pill.png" alt="用药提醒" class="stat-icon-img" />
            </div>
            <div class="stat-info">
              <div class="stat-label">用药提醒</div>
              <count-to :start-val="0" :end-val="totalExpiry" :duration="2400" class="stat-value" />
            </div>
            <div class="stat-badge stat-badge-expiry">药品</div>
          </div>
        </el-col>
      </el-row>
    </div>

    <!-- 表格区域 -->
    <div class="tables-section">
      <el-row :gutter="16" class="tables-row">
        <!-- 健康预警表格 -->
        <el-col :xs="24" :sm="24" :md="12" class="table-col">
          <el-card shadow="never" class="content-card">
            <div slot="header" class="table-card-header" ref="warn">
              <div class="header-left">
                <span class="header-dot dot-red"></span>
                <span class="header-title">健康预警</span>
              </div>
              <el-tag size="mini" effect="dark" type="danger">{{ totalWarn }} 条记录</el-tag>
            </div>
            <div class="table-wrapper">
              <WmsTable v-loading="loading" :data="warnList" class="stats-table">
                <el-table-column align="center" label="编号" prop="id" width="60"></el-table-column>
                <el-table-column align="center" label="老人姓名" prop="itemName">
                  <template v-slot="{ row }">
                    <span class="text-warn">{{ row.itemName }}</span>
                  </template>
                </el-table-column>
                <el-table-column align="center" label="房间号" prop="itemNo"></el-table-column>
                <el-table-column align="center" label="床位/区域">
                  <template v-slot="{ row }">
                    <span v-if="row.warehouseName">{{ row.warehouseName }}</span>
                    <span v-if="row.areaName">/{{ row.areaName }}</span>
                  </template>
                </el-table-column>
                <el-table-column align="center" label="健康状态">
                  <template v-slot="{ row }">
                    <span class="text-warn-bold">{{ row.quantity }}</span>
                  </template>
                </el-table-column>
                <el-table-column align="center" label="护理等级" prop="saftyQuantity"></el-table-column>
              </WmsTable>
            </div>
            <div class="table-footer">
              <pagination v-show="totalWarn > 0" :total="totalWarn" :page.sync="queryWarnParams.pageNum"
                :limit.sync="queryWarnParams.pageSize" @pagination="getWarnList" :autoScroll="ifScroll" />
            </div>
          </el-card>
        </el-col>

        <!-- 用药提醒表格 -->
        <el-col :xs="24" :sm="24" :md="12" class="table-col">
          <el-card shadow="never" class="content-card">
            <div slot="header" class="table-card-header" ref="expiry">
              <div class="header-left">
                <span class="header-dot dot-purple"></span>
                <span class="header-title">用药提醒</span>
              </div>
              <el-tag size="mini" effect="dark" type="warning">{{ totalExpiry }} 条记录</el-tag>
            </div>
            <div class="table-wrapper">
              <WmsTable v-loading="loading" :data="expiryList" class="stats-table">
                <el-table-column label="编号" align="center" prop="itemNo" v-if="columns[0].visible" width="60" />
                <el-table-column label="老人姓名" align="center" prop="itemName" v-if="columns[1].visible">
                  <template slot-scope="scope">
                    <span class="text-warn">{{ scope.row.itemName }}</span>
                  </template>
                </el-table-column>
                <el-table-column label="护理等级" align="center" prop="itemTypeName" v-if="columns[2].visible" />
                <el-table-column label="服药频率" align="center" prop="unit" v-if="columns[3].visible" />
                <el-table-column label="所在楼层" align="center" prop="warehouseName" v-if="columns[6].visible" />
                <el-table-column label="房间号" align="center" prop="areaName" v-if="columns[5].visible" />
                <el-table-column label="责任护工" align="center" prop="rackName" v-if="columns[4].visible" />
                <el-table-column label="安全库存" align="center" prop="quantity" v-if="columns[7].visible" />
                <el-table-column label="药品有效期" align="center" prop="expiryDate" width="110" v-if="columns[8].visible">
                  <template slot-scope="scope">
                    <span class="text-expiry">{{ parseTime(scope.row.expiryDate, '{yyyy}-{mm}-{dd}') }}</span>
                  </template>
                </el-table-column>
                <el-table-column label="备注" align="center" prop="remark" v-if="columns[9].visible" />
              </WmsTable>
            </div>
            <div class="table-footer">
              <pagination v-show="totalExpiry > 0" :total="totalExpiry" :page.sync="queryExpiryParams.pageNum"
                :limit.sync="queryExpiryParams.pageSize" @pagination="getExpiryList" :autoScroll="ifScroll" />
            </div>
          </el-card>
        </el-col>
      </el-row>
    </div>
  </div>
</template>

<script>
import PanelGroup from '@/views/components/PanelGroup'
import { mapGetters } from 'vuex'
import CountTo from "vue-count-to"
import { listWarnInventory } from "@/api/wms/inventory";
import { listExpiryItem } from "@/api/wms/item";

export default {
  components: {
    PanelGroup,
    CountTo
  },
  data() {
    return {
      nowTime: '',
      greetingText: '',
      warnList: [],
      expiryList: [],
      queryWarnParams: {
        pageNum: 1,
        pageSize: 10
      },
      queryExpiryParams: {
        pageNum: 1,
        pageSize: 10
      },
      totalWarn: 0,
      totalExpiry: 0,
      columns: [
        { key: 1, label: "编号", visible: true },
        { key: 2, label: "名称", visible: true },
        { key: 3, label: "分类", visible: true },
        { key: 4, label: "单位类别", visible: true },
        { key: 5, label: "所属货架", visible: false },
        { key: 6, label: "所属库区", visible: true },
        { key: 7, label: "所属仓库", visible: true },
        { key: 8, label: "安全库存", visible: true },
        { key: 9, label: "有效期", visible: true },
        { key: 11, label: "备注", visible: false },
      ],
      ifScroll: false
    }
  },
  computed: {
    ...mapGetters([
      'avatar',
      'name',
      "areaList",
      "warehouseList",
      "supplierList",
      "customerList",
      "carrierList",
      "warehouseMap",
      "areaMap"
    ])
  },
  created() {
    this.showTimes()
    this.updateGreeting()
    this.getWarnList()
    this.getExpiryList()
  },
  methods: {
    getWarnList() {
      this.loading = true;
      const { pageNum, pageSize } = this.queryWarnParams;
      const pageReq = { page: pageNum - 1, size: pageSize }
      listWarnInventory(pageReq).then((response) => {
        const { content, totalElements } = response
        this.warnList = content;
        this.totalWarn = totalElements;
        this.loading = false;
      });
    },
    getExpiryList() {
      this.loading = true;
      const { pageNum, pageSize } = this.queryExpiryParams;
      const pageReq = { page: pageNum - 1, size: pageSize }
      listExpiryItem(pageReq).then((response) => {
        const { content, totalElements } = response
        content.forEach((item) => {
          item.warehouseName = this.warehouseMap.get(item.warehouseId);
        });
        content.forEach((item) => {
          item.areaName = this.areaMap.get(item.areaId);
        });
        this.expiryList = content;
        this.totalExpiry = totalElements;
        this.loading = false;
      });
    },
    updateGreeting() {
      const hh = new Date().getHours()
      if (hh < 6) {
        this.greetingText = '夜深了 🌙'
      } else if (hh < 12) {
        this.greetingText = '早上好 ☀️'
      } else if (hh < 14) {
        this.greetingText = '中午好 🌤'
      } else if (hh < 18) {
        this.greetingText = '下午好 🌈'
      } else {
        this.greetingText = '晚上好 🌙'
      }
    },
    showTimes() {
      const now = new Date()
      const year = now.getFullYear()
      const month = String(now.getMonth() + 1).padStart(2, '0')
      const date = String(now.getDate()).padStart(2, '0')
      const weeks = ['日', '一', '二', '三', '四', '五', '六']
      const getWeek = '星期' + weeks[now.getDay()]
      this.nowTime = `${year}年${month}月${date}日 ${getWeek}`
    },
    handleGo(path) {
      this.$router.push(path)
    },
    goAnchor(elementName) {
      this.$nextTick(() => {
        const el = this.$refs[elementName]
        if (el) {
          el.scrollIntoView({
            behavior: "smooth",
            block: "start"
          });
        }
      })
    }
  }
}
</script>

<style scoped lang="scss">
/* ==================== CSS 变量 ==================== */
$primary: #5b8cff;
$primary-light: #7ba5ff;
$primary-dark: #3d6fe6;
$warm-bg: #f5f0eb;
$card-bg: rgba(255, 255, 255, 0.75);

/* 卡片主题色 */
$blue: #5b8cff;
$teal: #2ec7c9;
$green: #67c23a;
$orange: #e6a23c;
$red: #f56c6c;
$purple: #a855f7;

/* ==================== 基础布局 ==================== */
.home-wrapper {
  min-height: 100vh;
  background: linear-gradient(160deg, #f5f0eb 0%, #e8e0d5 25%, #f0ebe4 50%, #f8f4f0 75%, #f5f0eb 100%);
  background-attachment: fixed;
  padding: 16px;
  display: flex;
  flex-direction: column;
  gap: 16px;
  overflow-x: hidden;
}

/* ==================== 欢迎区域 ==================== */
.welcome-section {
  position: relative;
  border-radius: 16px;
  overflow: hidden;
  background: linear-gradient(135deg, #5b8cff 0%, #7ba5ff 30%, #9dc1ff 60%, #c4d9ff 100%);
  box-shadow: 0 8px 32px rgba(91, 140, 255, 0.25);

  .welcome-content {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 24px 28px;
    position: relative;
    z-index: 1;
  }

  .welcome-text {
    color: #fff;

    .greeting {
      font-size: 16px;
      font-weight: 400;
      margin: 0 0 6px;
      opacity: 0.9;
      letter-spacing: 0.5px;
    }

    .username {
      font-size: 26px;
      font-weight: 700;
      margin: 0 0 8px;
      text-shadow: 0 2px 8px rgba(0, 0, 0, 0.15);
    }

    .welcome-desc {
      font-size: 13px;
      margin: 0;
      opacity: 0.8;
      letter-spacing: 0.3px;
    }
  }

  .welcome-decoration {
    position: relative;
    width: 160px;
    height: 110px;
    flex-shrink: 0;

    .welcome-svg {
      width: 100%;
      height: 100%;
    }

    .deco-circle {
      position: absolute;
      border-radius: 50%;
      background: rgba(255, 255, 255, 0.1);
    }

    .deco-1 {
      width: 60px;
      height: 60px;
      top: -10px;
      right: 10px;
    }

    .deco-2 {
      width: 40px;
      height: 40px;
      bottom: 5px;
      right: -5px;
    }

    .deco-3 {
      width: 25px;
      height: 25px;
      top: 20px;
      right: 80px;
    }
  }
}

/* ==================== 分区标题 ==================== */
.section-title {
  font-size: 15px;
  font-weight: 600;
  color: #303133;
  margin: 0 0 12px;
  display: flex;
  align-items: center;
  gap: 8px;

  .title-icon {
    color: $primary;
    font-size: 12px;
  }
}

/* ==================== 统计卡片 ==================== */
.stats-section {
  background: rgba(255, 255, 255, 0.65);
  backdrop-filter: blur(12px);
  -webkit-backdrop-filter: blur(12px);
  border-radius: 16px;
  padding: 20px 12px 8px;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.04);
  border: 1px solid rgba(255, 255, 255, 0.6);
}

.stats-grid {
  display: flex;
  flex-wrap: wrap;
}

.stat-col {
  margin-bottom: 12px;
}

.stat-card {
  position: relative;
  border-radius: 12px;
  padding: 16px 14px;
  cursor: pointer;
  overflow: hidden;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  display: flex;
  align-items: center;
  gap: 12px;
  background: rgba(255, 255, 255, 0.7);
  border: 1px solid rgba(0, 0, 0, 0.05);
  min-height: 56px;

  &:hover {
    transform: translateY(-3px);
    box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
    border-color: transparent;

    .stat-badge {
      opacity: 1;
      transform: translateX(0);
    }

    .stat-icon-box {
      transform: scale(1.08);
    }
  }

  &:active {
    transform: translateY(-1px);
  }

  /* 底部装饰线 */
  &::before {
    content: '';
    position: absolute;
    bottom: 0;
    left: 12px;
    right: 12px;
    height: 3px;
    border-radius: 3px;
    opacity: 0.6;
  }
}

/* 各卡片颜色主题 */
.stat-card-blue::before { background: linear-gradient(90deg, #5b8cff, #7ba5ff); }
.stat-card-teal::before { background: linear-gradient(90deg, #2ec7c9, #61ddde); }
.stat-card-green::before { background: linear-gradient(90deg, #67c23a, #85ce61); }
.stat-card-orange::before { background: linear-gradient(90deg, #e6a23c, #ebb563); }
.stat-card-red::before { background: linear-gradient(90deg, #f56c6c, #f78989); }
.stat-card-purple::before { background: linear-gradient(90deg, #a855f7, #c084fc); }

.stat-icon-box {
  width: 46px;
  height: 46px;
  min-width: 46px;
  border-radius: 12px;
  display: flex;
  align-items: center;
  justify-content: center;
  transition: transform 0.3s ease;
  background: rgba(91, 140, 255, 0.1);
  flex-shrink: 0;
}

.stat-card-blue .stat-icon-box { background: rgba(91, 140, 255, 0.1); }
.stat-card-teal .stat-icon-box { background: rgba(46, 199, 201, 0.1); }
.stat-card-green .stat-icon-box { background: rgba(103, 194, 58, 0.1); }
.stat-card-orange .stat-icon-box { background: rgba(230, 162, 60, 0.1); }
.stat-card-red .stat-icon-box { background: rgba(245, 108, 108, 0.1); }
.stat-card-purple .stat-icon-box { background: rgba(168, 85, 247, 0.1); }

.stat-icon-img {
  width: 30px;
  height: 30px;
}

.stat-icon-svg {
  font-size: 24px;
}

.stat-card-blue .stat-icon-svg { color: #5b8cff; }
.stat-card-teal .stat-icon-svg { color: #2ec7c9; }
.stat-card-green .stat-icon-svg { color: #67c23a; }
.stat-card-orange .stat-icon-svg { color: #e6a23c; }
.stat-card-red .stat-icon-svg { color: #f56c6c; }
.stat-card-purple .stat-icon-svg { color: #a855f7; }

.stat-info {
  flex: 1;
  min-width: 0;
}

.stat-label {
  font-size: 12px;
  color: #909399;
  margin-bottom: 2px;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.stat-value {
  font-size: 22px;
  font-weight: 700;
  color: #303133;
  line-height: 1.2;
}

.stat-badge {
  position: absolute;
  top: 10px;
  right: 10px;
  font-size: 10px;
  color: #c0c4cc;
  background: rgba(0, 0, 0, 0.03);
  padding: 2px 8px;
  border-radius: 10px;
  opacity: 0;
  transform: translateX(5px);
  transition: all 0.3s ease;
}

.stat-badge-warn { color: #f56c6c; background: rgba(245, 108, 108, 0.08); }
.stat-badge-expiry { color: #a855f7; background: rgba(168, 85, 247, 0.08); }

/* ==================== 表格区域 ==================== */
.tables-section {
  flex: 1;
}

.tables-row {
  display: flex;
  flex-wrap: wrap;
}

.table-col {
  margin-bottom: 16px;
  display: flex;
  flex-direction: column;

  .el-card {
    flex: 1;
    display: flex;
    flex-direction: column;
  }
}

.content-card {
  border-radius: 16px !important;
  border: 1px solid rgba(0, 0, 0, 0.04) !important;
  background: rgba(255, 255, 255, 0.7);
  backdrop-filter: blur(12px);
  -webkit-backdrop-filter: blur(12px);
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.04) !important;
  overflow: hidden;

  ::v-deep .el-card__header {
    padding: 16px 20px 12px;
    border-bottom: 1px solid rgba(0, 0, 0, 0.05);
    background: transparent;
  }

  ::v-deep .el-card__body {
    padding: 0;
    flex: 1;
    display: flex;
    flex-direction: column;
  }
}

.table-card-header {
  display: flex;
  justify-content: space-between;
  align-items: center;

  .header-left {
    display: flex;
    align-items: center;
    gap: 8px;
  }

  .header-dot {
    width: 8px;
    height: 8px;
    border-radius: 50%;
    flex-shrink: 0;
  }

  .dot-red { background: #f56c6c; box-shadow: 0 0 6px rgba(245, 108, 108, 0.5); }
  .dot-purple { background: #a855f7; box-shadow: 0 0 6px rgba(168, 85, 247, 0.5); }

  .header-title {
    font-size: 15px;
    font-weight: 600;
    color: #303133;
  }
}

.table-wrapper {
  flex: 1;
  overflow: hidden;
}

.table-footer {
  padding: 8px 12px;
  border-top: 1px solid rgba(0, 0, 0, 0.04);
}

.stats-table {
  ::v-deep .el-table__header-wrapper th {
    background: rgba(91, 140, 255, 0.04) !important;
    color: #606266;
    font-weight: 500;
    font-size: 12px;
    padding: 10px 0;
    border-bottom: 1px solid rgba(0, 0, 0, 0.05);
  }

  ::v-deep .el-table__body-wrapper td {
    padding: 10px 0;
    font-size: 13px;
    color: #606266;
    border-bottom: 1px solid rgba(0, 0, 0, 0.03);
  }

  ::v-deep .el-table__row:hover > td {
    background: rgba(91, 140, 255, 0.03) !important;
  }
}

.text-warn {
  color: #f56c6c;
}

.text-warn-bold {
  color: #f56c6c;
  font-weight: 700;
}

.text-expiry {
  color: #e6a23c;
  font-weight: 600;
}

/* ==================== 桌面端响应式 ==================== */
@media (max-width: 1200px) {
  .stat-value {
    font-size: 20px;
  }
}

@media (max-width: 992px) {
  .home-wrapper {
    padding: 12px;
    gap: 12px;
  }

  .welcome-section .welcome-content {
    padding: 20px;
  }

  .welcome-section .welcome-decoration {
    width: 120px;
    height: 84px;
  }

  .stats-section {
    padding: 16px 8px 4px;
  }
}

/* ==================== 移动端 ≤ 768px ==================== */
@media (max-width: 768px) {
  .home-wrapper {
    padding: 8px;
    gap: 10px;
  }

  .welcome-section {
    border-radius: 12px;

    .welcome-content {
      padding: 16px;
    }

    .welcome-text {
      .greeting {
        font-size: 14px;
      }

      .username {
        font-size: 22px;
      }

      .welcome-desc {
        font-size: 12px;
      }
    }

    .welcome-decoration {
      width: 100px;
      height: 70px;
    }
  }

  .stats-section {
    padding: 14px 4px 2px;
    border-radius: 12px;
  }

  .section-title {
    font-size: 14px;
    margin-bottom: 8px;
  }

  .stat-col {
    margin-bottom: 8px;
  }

  .stat-card {
    padding: 12px 10px;
    border-radius: 10px;
    gap: 10px;
    min-height: 50px;
  }

  .stat-icon-box {
    width: 40px;
    height: 40px;
    min-width: 40px;
    border-radius: 10px;
  }

  .stat-icon-img {
    width: 24px;
    height: 24px;
  }

  .stat-icon-svg {
    font-size: 20px;
  }

  .stat-label {
    font-size: 11px;
  }

  .stat-value {
    font-size: 18px;
  }

  .content-card {
    border-radius: 12px !important;
  }

  .stats-table {
    ::v-deep .el-table__header-wrapper th {
      font-size: 11px;
      padding: 8px 0;
    }

    ::v-deep .el-table__body-wrapper td {
      font-size: 12px;
      padding: 8px 0;
    }
  }

  .table-card-header .header-title {
    font-size: 14px;
  }
}

/* ==================== 移动端严格 ≤ 445px ==================== */
@media (max-width: 445px) {
  .home-wrapper {
    padding: 6px;
    gap: 8px;
  }

  /* 欢迎区域 - 紧凑布局 */
  .welcome-section {
    border-radius: 10px;

    .welcome-content {
      padding: 14px 12px;
      flex-direction: column;
      align-items: flex-start;
    }

    .welcome-text {
      width: 100%;

      .greeting {
        font-size: 13px;
        margin-bottom: 2px;
      }

      .username {
        font-size: 20px;
        margin-bottom: 2px;
      }

      .welcome-desc {
        font-size: 11px;
        opacity: 0.75;
      }
    }

    .welcome-decoration {
      display: none;
    }
  }

  /* 统计区域 */
  .stats-section {
    padding: 12px 2px 0;
    border-radius: 10px;
  }

  .section-title {
    font-size: 13px;
    margin-bottom: 6px;
    padding: 0 8px;
  }

  .stat-col {
    margin-bottom: 6px;
  }

  .stat-card {
    padding: 10px 8px;
    border-radius: 8px;
    gap: 8px;
    min-height: 44px;
    -webkit-tap-highlight-color: transparent;
  }

  .stat-icon-box {
    width: 36px;
    height: 36px;
    min-width: 36px;
    border-radius: 8px;
  }

  .stat-icon-img {
    width: 22px;
    height: 22px;
  }

  .stat-icon-svg {
    font-size: 18px;
  }

  .stat-label {
    font-size: 10px;
  }

  .stat-value {
    font-size: 16px;
  }

  .stat-badge {
    top: 6px;
    right: 6px;
    font-size: 9px;
    padding: 1px 6px;
  }

  /* 表格区域 - 堆叠布局 */
  .tables-section {
    .tables-row {
      flex-direction: column;
    }
  }

  .table-col {
    margin-bottom: 10px;
    width: 100%;
    max-width: 100%;
    flex: 0 0 100%;
  }

  .content-card {
    border-radius: 10px !important;

    ::v-deep .el-card__header {
      padding: 12px 14px 8px;
    }
  }

  .table-card-header {
    .header-dot {
      width: 7px;
      height: 7px;
    }

    .header-title {
      font-size: 13px;
    }

    .el-tag {
      font-size: 10px;
      padding: 0 6px;
      height: 22px;
      line-height: 22px;
    }
  }

  /* 表格横向滚动适配 */
  .table-wrapper {
    overflow-x: auto;
    -webkit-overflow-scrolling: touch;

    ::v-deep .el-table {
      min-width: 480px;
    }
  }

  .stats-table {
    ::v-deep .el-table__header-wrapper th {
      font-size: 10px;
      padding: 6px 4px;
    }

    ::v-deep .el-table__body-wrapper td {
      font-size: 11px;
      padding: 6px 4px;
    }
  }

  .table-footer {
    padding: 6px 8px;

    ::v-deep .pagination-container {
      justify-content: center;
    }

    ::v-deep .el-pagination {
      display: flex;
      justify-content: center;
      flex-wrap: wrap;

      button,
      .el-pager li {
        min-width: 28px;
        height: 28px;
        line-height: 28px;
        font-size: 12px;
      }

      .el-pagination__jump,
      .el-pagination__sizes {
        display: none;
      }
    }
  }
}

/* ==================== 小屏手机 ≤ 375px ==================== */
@media (max-width: 375px) {
  .welcome-section .welcome-content {
    padding: 12px 10px;
  }

  .welcome-section .welcome-text .username {
    font-size: 18px;
  }

  .stat-card {
    padding: 8px 6px;
    gap: 6px;
    min-height: 42px;
  }

  .stat-icon-box {
    width: 32px;
    height: 32px;
    min-width: 32px;
    border-radius: 6px;
  }

  .stat-icon-img {
    width: 20px;
    height: 20px;
  }

  .stat-value {
    font-size: 15px;
  }

  .stat-label {
    font-size: 9px;
  }
}
</style>
