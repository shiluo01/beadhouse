<template>
  <div class="login-page">
    <!-- 纯CSS几何装饰（由伪元素 + 独立div实现） -->
    <div class="bg-blob bg-blob-1"></div>
    <div class="bg-blob bg-blob-2"></div>
    <div class="bg-blob bg-blob-3"></div>
    <div class="bg-dots"></div>

    <!-- 登录卡片容器 -->
    <div class="login-container">
      <div class="login-card">
        <!-- Logo/品牌区 -->
        <div class="login-brand">
          <div class="brand-icon">
            <svg viewBox="0 0 1024 1024" width="48" height="48">
              <path d="M512 64C264.6 64 64 264.6 64 512s200.6 448 448 448 448-200.6 448-448S759.4 64 512 64zm0 820c-205.4 0-372-166.6-372-372s166.6-372 372-372 372 166.6 372 372-166.6 372-372 372z" fill="currentColor"/>
              <path d="M512 256c-45.2 0-82 36.8-82 82v144c0 45.2 36.8 82 82 82s82-36.8 82-82V338c0-45.2-36.8-82-82-82zM448 512c0-18.6 7.6-35.4 19.8-47.6L390 386.6c-24 24.2-38.8 57.6-38.8 95.4v112c0 37.8 14.8 71.2 38.8 95.4l77.8-77.8C455.6 599.4 448 582.6 448 512zm128 0c0 70.6-7.6 87.4-19.8 99.6L634 689.4c24-24.2 38.8-57.6 38.8-95.4V482c0-37.8-14.8-71.2-38.8-95.4l-77.8 77.8C568.4 476.6 576 493.4 576 512zM512 384c-15.4 0-28 12.6-28 28v144c0 15.4 12.6 28 28 28s28-12.6 28-28V412c0-15.4-12.6-28-28-28zm0 288c-17.6 0-32-14.4-32-32s14.4-32 32-32 32 14.4 32 32-14.4 32-32 32z" fill="currentColor"/>
            </svg>
          </div>
          <h1 class="brand-title">养老院管理系统</h1>
          <p class="brand-subtitle">用心呵护 · 智慧养老</p>
        </div>

        <!-- 登录/注册 标签切换 -->
        <div class="mode-tabs">
          <div
            class="mode-tab"
            :class="{ active: activeMode === 'login' }"
            @click="switchMode('login')"
          >
            <span>登 录</span>
            <span class="tab-underline"></span>
          </div>
          <div class="mode-tab-divider"></div>
          <div
            class="mode-tab"
            :class="{ active: activeMode === 'register' }"
            @click="switchMode('register')"
          >
            <span>注 册</span>
            <span class="tab-underline"></span>
          </div>
        </div>

        <!-- ========== 登录表单 ========== -->
        <el-form
          v-show="activeMode === 'login'"
          ref="loginForm"
          :model="loginForm"
          :rules="loginRules"
          class="login-form"
          @submit.native.prevent
        >
          <!-- 账号 -->
          <el-form-item prop="username" class="form-item-custom">
            <el-input
              v-model="loginForm.username"
              type="text"
              auto-complete="off"
              placeholder="请输入账号"
              size="large"
              class="input-custom"
            >
              <svg-icon slot="prefix" icon-class="user" class="el-input__icon input-prefix-icon" />
            </el-input>
          </el-form-item>

          <!-- 密码 -->
          <el-form-item prop="password" class="form-item-custom">
            <el-input
              v-model="loginForm.password"
              type="password"
              auto-complete="off"
              placeholder="请输入密码"
              size="large"
              class="input-custom"
              @keyup.enter.native="handleLogin"
            >
              <svg-icon slot="prefix" icon-class="password" class="el-input__icon input-prefix-icon" />
            </el-input>
          </el-form-item>

          <!-- 验证码 -->
          <el-form-item prop="code" v-if="captchaEnabled" class="form-item-custom">
            <el-input
              v-model="loginForm.code"
              auto-complete="off"
              placeholder="请输入验证码"
              size="large"
              class="input-captcha"
              @keyup.enter.native="handleLogin"
            >
              <svg-icon slot="prefix" icon-class="validCode" class="el-input__icon input-prefix-icon" />
            </el-input>
            <div class="captcha-box" @click="getCode">
              <img :src="codeUrl" class="captcha-img" alt="验证码" />
              <span class="captcha-tip">点击刷新</span>
            </div>
          </el-form-item>

          <!-- 记住密码 & 忘记密码 -->
          <div class="form-options">
            <el-checkbox v-model="loginForm.rememberMe" class="remember-check">记住密码</el-checkbox>
          </div>

          <!-- 登录按钮 -->
          <el-form-item class="form-item-custom form-item-btn">
            <el-button
              :loading="loading"
              type="primary"
              size="large"
              class="login-btn"
              @click.native.prevent="handleLogin"
            >
              <span v-if="!loading">登 录</span>
              <span v-else>登录中...</span>
            </el-button>
          </el-form-item>

          <!-- 切换到注册 -->
          <div class="form-footer">
            <span class="footer-text">还没有账号？</span>
            <a class="footer-link" @click.prevent="switchMode('register')">立即注册</a>
          </div>
        </el-form>

        <!-- ========== 注册表单 ========== -->
        <el-form
          v-show="activeMode === 'register'"
          ref="registerForm"
          :model="registerForm"
          :rules="registerRules"
          class="login-form"
          @submit.native.prevent
        >
          <!-- 用户名 -->
          <el-form-item prop="username" class="form-item-custom">
            <el-input
              v-model="registerForm.username"
              type="text"
              auto-complete="off"
              placeholder="请输入用户名"
              size="large"
              class="input-custom"
            >
              <svg-icon slot="prefix" icon-class="user" class="el-input__icon input-prefix-icon" />
            </el-input>
          </el-form-item>

          <!-- 邮箱（可选） -->
          <el-form-item prop="email" class="form-item-custom">
            <el-input
              v-model="registerForm.email"
              type="text"
              auto-complete="off"
              placeholder="请输入邮箱（可选）"
              size="large"
              class="input-custom"
            >
              <svg-icon slot="prefix" icon-class="email" class="el-input__icon input-prefix-icon" />
            </el-input>
          </el-form-item>

          <!-- 密码 -->
          <el-form-item prop="password" class="form-item-custom">
            <el-input
              v-model="registerForm.password"
              type="password"
              auto-complete="off"
              placeholder="请设置密码（至少6位）"
              size="large"
              class="input-custom"
            >
              <svg-icon slot="prefix" icon-class="password" class="el-input__icon input-prefix-icon" />
            </el-input>
          </el-form-item>

          <!-- 确认密码 -->
          <el-form-item prop="confirmPassword" class="form-item-custom">
            <el-input
              v-model="registerForm.confirmPassword"
              type="password"
              auto-complete="off"
              placeholder="请再次输入密码"
              size="large"
              class="input-custom"
              @keyup.enter.native="handleRegister"
            >
              <svg-icon slot="prefix" icon-class="password" class="el-input__icon input-prefix-icon" />
            </el-input>
          </el-form-item>

          <!-- 注册按钮 -->
          <el-form-item class="form-item-custom form-item-btn">
            <el-button
              :loading="registerLoading"
              type="primary"
              size="large"
              class="login-btn register-btn"
              @click.native.prevent="handleRegister"
            >
              <span v-if="!registerLoading">注 册</span>
              <span v-else>注册中...</span>
            </el-button>
          </el-form-item>

          <!-- 切换到登录 -->
          <div class="form-footer">
            <span class="footer-text">已有账号？</span>
            <a class="footer-link" @click.prevent="switchMode('login')">立即登录</a>
          </div>
        </el-form>
      </div>

      <!-- 底部版权 -->
      <div class="login-copyright">
        <span>Copyright &copy; 2024 养老院管理系统 All Rights Reserved.</span>
      </div>
    </div>
  </div>
</template>

<script>
import { getCodeImg } from "@/api/login";
import Cookies from "js-cookie";
import { encrypt, decrypt } from '@/utils/jsencrypt'

export default {
  name: "Login",
  data() {
    const validatePass = (rule, value, callback) => {
      if (value === '') {
        callback(new Error('请再次输入密码'));
      } else if (value !== this.registerForm.password) {
        callback(new Error('两次输入密码不一致'));
      } else {
        callback();
      }
    };
    const validateEmail = (rule, value, callback) => {
      if (value && !/^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/.test(value)) {
        callback(new Error('请输入正确的邮箱格式'));
      } else {
        callback();
      }
    };
    return {
      codeUrl: "",
      // 当前激活模式：login | register
      activeMode: 'login',
      loginForm: {
        username: "",
        password: "",
        rememberMe: false,
        code: "",
        uuid: ""
      },
      loginRules: {
        username: [
          { required: true, trigger: "blur", message: "请输入您的账号" }
        ],
        password: [
          { required: true, trigger: "blur", message: "请输入您的密码" }
        ],
        code: [{ required: true, trigger: "change", message: "请输入验证码" }]
      },
      // 注册表单
      registerForm: {
        username: "",
        email: "",
        password: "",
        confirmPassword: ""
      },
      registerRules: {
        username: [
          { required: true, trigger: "blur", message: "请输入用户名" },
          { min: 2, max: 20, message: "用户名长度在 2 到 20 个字符", trigger: "blur" }
        ],
        email: [
          { validator: validateEmail, trigger: "blur" }
        ],
        password: [
          { required: true, trigger: "blur", message: "请设置密码" },
          { min: 6, max: 20, message: "密码长度在 6 到 20 个字符", trigger: "blur" }
        ],
        confirmPassword: [
          { required: true, trigger: "blur", message: "请再次输入密码" },
          { validator: validatePass, trigger: "blur" }
        ]
      },
      loading: false,
      registerLoading: false,
      // 验证码开关
      captchaEnabled: true,
      redirect: undefined
    };
  },
  watch: {
    $route: {
      handler: function(route) {
        this.redirect = route.query && route.query.redirect;
      },
      immediate: true
    }
  },
  created() {
    this.getCode();
    this.getCookie();
  },
  methods: {
    getCode() {
      getCodeImg().then(res => {
        this.captchaEnabled = res.captchaOnOff === undefined ? true : res.captchaOnOff;
        if (this.captchaEnabled) {
          this.codeUrl = "data:image/gif;base64," + res.img;
          this.loginForm.uuid = res.uuid;
        }
      });
    },
    getCookie() {
      const username = Cookies.get("username");
      const password = Cookies.get("password");
      const rememberMe = Cookies.get('rememberMe')
      this.loginForm = {
        username: username === undefined ? this.loginForm.username : username,
        password: password === undefined ? this.loginForm.password : decrypt(password),
        rememberMe: rememberMe === undefined ? false : Boolean(rememberMe)
      };
    },

    handleLogin() {
      this.$refs.loginForm.validate(valid => {
        if (valid) {
          this.loading = true;
          if (this.loginForm.rememberMe) {
            Cookies.set("username", this.loginForm.username, { expires: 30 });
            Cookies.set("password", encrypt(this.loginForm.password), { expires: 30 });
            Cookies.set('rememberMe', this.loginForm.rememberMe, { expires: 30 });
          } else {
            Cookies.remove("username");
            Cookies.remove("password");
            Cookies.remove('rememberMe');
          }
          this.$store.dispatch("Login", this.loginForm).then(() => {
            this.$router.push({ path: this.redirect || "/" }).catch(()=>{});
          }).catch(() => {
            this.loading = false;
            if (this.captchaEnabled) {
              this.getCode();
            }
          });
        }
      });
    },

    /** 注册 */
    handleRegister() {
      this.$refs.registerForm.validate(valid => {
        if (valid) {
          this.registerLoading = true;
          this.$store.dispatch("Register", {
            username: this.registerForm.username,
            password: this.registerForm.password,
            email: this.registerForm.email
          }).then(() => {
            this.$modal.msgSuccess("注册成功，欢迎加入！");
            this.$router.push({ path: this.redirect || "/" }).catch(()=>{});
          }).catch(() => {
            this.registerLoading = false;
          });
        }
      });
    },

    /** 切换登录/注册模式 */
    switchMode(mode) {
      this.activeMode = mode;
      // 切换时清空表单校验状态
      this.$nextTick(() => {
        if (this.$refs.loginForm) this.$refs.loginForm.clearValidate();
        if (this.$refs.registerForm) this.$refs.registerForm.clearValidate();
      });
    }
  }
};
</script>

<style rel="stylesheet/scss" lang="scss">
/* ==================== 移动端优先 基础样式 ==================== */

.login-page {
  position: relative;
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 100vh;
  min-height: 100dvh; /* 动态视口高度，适配移动端浏览器地址栏 */
  /* 纯CSS多层渐变背景 — 暖色调养老主题 */
  background:
    /* 顶层：微妙的网格纹理 */
    repeating-linear-gradient(
      0deg,
      transparent,
      transparent 40px,
      rgba(102, 126, 234, 0.015) 40px,
      rgba(102, 126, 234, 0.015) 41px
    ),
    repeating-linear-gradient(
      90deg,
      transparent,
      transparent 40px,
      rgba(102, 126, 234, 0.015) 40px,
      rgba(102, 126, 234, 0.015) 41px
    ),
    /* 中层：径向光斑 */
    radial-gradient(ellipse at 15% 80%, rgba(118, 75, 162, 0.12) 0%, transparent 50%),
    radial-gradient(ellipse at 85% 20%, rgba(102, 126, 234, 0.10) 0%, transparent 50%),
    radial-gradient(ellipse at 50% 50%, rgba(56, 249, 215, 0.06) 0%, transparent 60%),
    /* 底层：柔和的多色渐变 */
    linear-gradient(
      160deg,
      #edeef7 0%,
      #e3e8f4 15%,
      #f0ede8 30%,
      #f5f0eb 50%,
      #faf5f8 65%,
      #f0eef5 80%,
      #e3e8f4 100%
    );
  background-attachment: fixed;
  padding: 20px 16px;
  box-sizing: border-box;
  overflow-x: hidden;
  overflow-y: auto;
}

/* ==================== 几何装饰元素 ==================== */

/* 模糊光斑 1 — 左下 */
.bg-blob {
  position: fixed;
  border-radius: 50%;
  pointer-events: none;
  z-index: 0;
  will-change: transform;
}

.bg-blob-1 {
  width: min(280px, 65vw);
  height: min(280px, 65vw);
  bottom: -15%;
  left: -10%;
  background: radial-gradient(circle, rgba(118, 75, 162, 0.13) 0%, transparent 70%);
  animation: blobFloat1 12s ease-in-out infinite;
}

/* 模糊光斑 2 — 右上 */
.bg-blob-2 {
  width: min(220px, 55vw);
  height: min(220px, 55vw);
  top: -8%;
  right: -8%;
  background: radial-gradient(circle, rgba(102, 126, 234, 0.11) 0%, transparent 70%);
  animation: blobFloat2 14s ease-in-out infinite;
}

/* 模糊光斑 3 — 中右 */
.bg-blob-3 {
  width: min(180px, 42vw);
  height: min(180px, 42vw);
  top: 55%;
  right: -12%;
  background: radial-gradient(circle, rgba(56, 249, 215, 0.08) 0%, transparent 70%);
  animation: blobFloat3 16s ease-in-out infinite;
}

@keyframes blobFloat1 {
  0%, 100% { transform: translate(0, 0) scale(1); }
  33%       { transform: translate(15px, -20px) scale(1.08); }
  66%       { transform: translate(-10px, 12px) scale(0.94); }
}

@keyframes blobFloat2 {
  0%, 100% { transform: translate(0, 0) scale(1); }
  33%       { transform: translate(-18px, 14px) scale(1.06); }
  66%       { transform: translate(12px, -10px) scale(0.95); }
}

@keyframes blobFloat3 {
  0%, 100% { transform: translate(0, 0) scale(1); }
  50%       { transform: translate(-14px, -16px) scale(1.1); }
}

/* 点阵装饰层 */
.bg-dots {
  position: fixed;
  inset: 0;
  pointer-events: none;
  z-index: 0;
  background-image:
    radial-gradient(circle, rgba(102, 126, 234, 0.08) 1px, transparent 1px);
  background-size: 28px 28px;
  opacity: 0.6;
}

/* 登录容器 */
.login-container {
  position: relative;
  z-index: 1;
  display: flex;
  flex-direction: column;
  align-items: center;
  width: 100%;
  max-width: 420px;
  animation: fadeInUp 0.6s ease-out;
}

@keyframes fadeInUp {
  from {
    opacity: 0;
    transform: translateY(30px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

/* 登录卡片 */
.login-card {
  width: 100%;
  border-radius: 20px;
  background: rgba(255, 255, 255, 0.88);
  backdrop-filter: blur(24px);
  -webkit-backdrop-filter: blur(24px);
  box-shadow:
    0 8px 40px rgba(102, 126, 234, 0.12),
    0 2px 8px rgba(0, 0, 0, 0.06);
  padding: 36px 28px 28px;
  box-sizing: border-box;
  transition: transform 0.3s ease, box-shadow 0.3s ease;
}

/* ==================== 品牌区域 ==================== */
.login-brand {
  text-align: center;
  margin-bottom: 32px;
}

.brand-icon {
  display: flex;
  align-items: center;
  justify-content: center;
  width: 72px;
  height: 72px;
  margin: 0 auto 16px;
  border-radius: 20px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: #fff;
  box-shadow: 0 8px 24px rgba(102, 126, 234, 0.4);
  transition: transform 0.3s ease;
}

.brand-icon:hover {
  transform: scale(1.05);
}

.brand-title {
  margin: 0;
  font-size: 24px;
  font-weight: 700;
  color: #2d2d40;
  letter-spacing: 2px;
}

.brand-subtitle {
  margin: 8px 0 0;
  font-size: 14px;
  color: #7e7e90;
  letter-spacing: 4px;
}

/* ==================== 登录/注册 模式切换标签 ==================== */
.mode-tabs {
  display: flex;
  align-items: center;
  justify-content: center;
  margin-bottom: 28px;
  gap: 0;
}

.mode-tab {
  position: relative;
  padding: 8px 24px;
  cursor: pointer;
  font-size: 15px;
  font-weight: 500;
  color: #999aad;
  text-align: center;
  transition: color 0.3s ease;
  user-select: none;
  -webkit-tap-highlight-color: transparent;
}

.mode-tab:hover {
  color: #667eea;
}

.mode-tab.active {
  color: #5a6fd4;
  font-weight: 600;
}

.mode-tab .tab-underline {
  position: absolute;
  bottom: -2px;
  left: 50%;
  transform: translateX(-50%) scaleX(0);
  width: 60%;
  height: 2.5px;
  border-radius: 2px;
  background: linear-gradient(90deg, #667eea, #764ba2);
  transition: transform 0.3s ease;
}

.mode-tab.active .tab-underline {
  transform: translateX(-50%) scaleX(1);
}

.mode-tab-divider {
  width: 1px;
  height: 18px;
  background: #e0e0e8;
  border-radius: 1px;
}

/* ==================== 表单样式 ==================== */
.login-form {
  width: 100%;
}

.form-item-custom {
  margin-bottom: 20px;
}

/* Element 输入框深度定制 */
.input-custom .el-input__inner {
  height: 50px;
  line-height: 50px;
  border-radius: 12px;
  border: 1.5px solid #e8e8ee;
  background: #f7f8fc;
  font-size: 15px;
  color: #333;
  padding-left: 46px;
  padding-right: 16px;
  transition: all 0.3s ease;
  box-sizing: border-box;
}

.input-custom .el-input__inner:focus {
  border-color: #667eea;
  background: #fff;
  box-shadow: 0 0 0 4px rgba(102, 126, 234, 0.1);
}

.input-custom .el-input__inner::placeholder {
  color: #b0b0c0;
  font-size: 14px;
}

.input-custom .el-input__prefix {
  left: 14px;
  display: flex;
  align-items: center;
}

/* 输入框前缀图标 */
.input-prefix-icon {
  font-size: 18px;
  color: #a0a0b8;
  line-height: 50px;
  transition: color 0.3s ease;
}

.input-custom.is-focus .input-prefix-icon {
  color: #667eea;
}

/* ==================== 验证码区域 ==================== */
.input-captcha {
  width: 58%;
}

.input-captcha .el-input__prefix {
  left: 14px;
  display: flex;
  align-items: center;
}

.input-captcha .el-input__inner {
  height: 50px;
  line-height: 50px;
  border-radius: 12px 0 0 12px;
  border: 1.5px solid #e8e8ee;
  background: #f7f8fc;
  font-size: 15px;
  color: #333;
  padding-left: 46px;
  padding-right: 12px;
  transition: all 0.3s ease;
}

.input-captcha .el-input__inner:focus {
  border-color: #667eea;
  background: #fff;
  box-shadow: 0 0 0 4px rgba(102, 126, 234, 0.1);
}

.captcha-box {
  position: relative;
  width: 42%;
  height: 50px;
  float: right;
  border-radius: 0 12px 12px 0;
  overflow: hidden;
  cursor: pointer;
  border: 1.5px solid #e8e8ee;
  border-left: none;
  background: #fff;
  box-sizing: border-box;
  transition: border-color 0.3s ease;
  display: flex;
  align-items: center;
  justify-content: center;
}

.captcha-box:hover {
  border-color: #667eea;
}

.captcha-box:hover .captcha-tip {
  opacity: 1;
}

.captcha-img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: opacity 0.3s ease;
}

.captcha-box:hover .captcha-img {
  opacity: 0.15;
}

.captcha-tip {
  position: absolute;
  font-size: 11px;
  color: #667eea;
  opacity: 0;
  transition: opacity 0.3s ease;
  pointer-events: none;
  font-weight: 500;
  white-space: nowrap;
}

/* ==================== 记住密码 & 选项区 ==================== */
.form-options {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
  padding: 0 4px;
}

.remember-check .el-checkbox__label {
  font-size: 14px;
  color: #666;
  font-weight: 400;
}

.remember-check .el-checkbox__input.is-checked .el-checkbox__inner {
  background-color: #667eea;
  border-color: #667eea;
}

.remember-check .el-checkbox__inner {
  border-radius: 4px;
  width: 16px;
  height: 16px;
}

.remember-check .el-checkbox__inner:hover {
  border-color: #667eea;
}

/* ==================== 登录按钮 ==================== */
.form-item-btn {
  margin-bottom: 16px;
}

.login-btn {
  width: 100%;
  height: 50px;
  border-radius: 12px;
  font-size: 17px;
  font-weight: 600;
  letter-spacing: 4px;
  border: none;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%) !important;
  box-shadow: 0 8px 24px rgba(102, 126, 234, 0.35);
  transition: all 0.3s ease;
  color: #fff;
}

.login-btn:hover {
  transform: translateY(-1px);
  box-shadow: 0 12px 32px rgba(102, 126, 234, 0.5);
}

.login-btn:active {
  transform: translateY(0);
}

.login-btn.is-loading {
  background: linear-gradient(135deg, #8e99e8 0%, #9a6fc0 100%) !important;
}

/* 注册按钮（不同渐变色区分） */
.register-btn {
  background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%) !important;
  box-shadow: 0 8px 24px rgba(67, 233, 123, 0.35);
  color: #fff;
}

.register-btn:hover {
  box-shadow: 0 12px 32px rgba(67, 233, 123, 0.5);
}

.register-btn.is-loading {
  background: linear-gradient(135deg, #6eec9a 0%, #6afae0 100%) !important;
}

/* 清除 Element 按钮默认样式干扰 */
.login-btn span {
  color: #fff;
}

/* ==================== 底部区域 ==================== */
.form-footer {
  text-align: center;
  padding-top: 4px;
}

.footer-text {
  font-size: 14px;
  color: #9090a5;
}

.footer-link {
  font-size: 14px;
  color: #667eea;
  font-weight: 500;
  text-decoration: none;
  margin-left: 4px;
  transition: color 0.3s ease;
}

.footer-link:hover {
  color: #764ba2;
}

/* ==================== 底部版权 ==================== */
.login-copyright {
  margin-top: 28px;
  text-align: center;
  font-size: 12px;
  color: rgba(120, 120, 140, 0.85);
  letter-spacing: 0.5px;
}

/* ==================== 移动端 425px 及以下 — 背景/装饰专项适配 ==================== */
@media (max-width: 425px) {
  .login-page {
    padding: 16px 12px;
    /* 移动端竖屏比例：渐变焦点上移，暖色调更集中 */
    background:
      repeating-linear-gradient(0deg, transparent, transparent 32px, rgba(102,126,234,0.012) 32px, rgba(102,126,234,0.012) 33px),
      repeating-linear-gradient(90deg, transparent, transparent 32px, rgba(102,126,234,0.012) 32px, rgba(102,126,234,0.012) 33px),
      radial-gradient(ellipse at 20% 90%, rgba(118,75,162,0.14) 0%, transparent 45%),
      radial-gradient(ellipse at 80% 10%, rgba(102,126,234,0.11) 0%, transparent 45%),
      radial-gradient(ellipse at 50% 40%, rgba(56,249,215,0.06) 0%, transparent 55%),
      linear-gradient(170deg, #edeef7 0%, #e8eaf5 10%, #f0ede8 30%, #f5f0eb 50%, #faf5f8 65%, #f0eef5 85%, #edeef7 100%);
  }

  /* 装饰光斑缩小 */
  .bg-blob-1 {
    width: 200px;
    height: 200px;
    bottom: -20%;
    left: -25%;
  }

  .bg-blob-2 {
    width: 160px;
    height: 160px;
    top: -12%;
    right: -20%;
  }

  .bg-blob-3 {
    width: 120px;
    height: 120px;
    top: 60%;
    right: -18%;
  }

  /* 点阵间距缩小 */
  .bg-dots {
    background-size: 24px 24px;
    opacity: 0.45;
  }

  /* 卡片调整 */
  .login-container {
    max-width: 100%;
  }

  .login-card {
    padding: 28px 20px 22px;
    border-radius: 18px;
    background: rgba(255, 255, 255, 0.85);
    backdrop-filter: blur(18px);
    -webkit-backdrop-filter: blur(18px);
  }

  .login-brand {
    margin-bottom: 24px;
  }

  .brand-icon {
    width: 60px;
    height: 60px;
    border-radius: 16px;
  }

  .brand-title {
    font-size: 22px;
    letter-spacing: 1.5px;
  }

  .brand-subtitle {
    font-size: 12px;
    letter-spacing: 3px;
  }

  .mode-tabs {
    margin-bottom: 22px;
  }

  .mode-tab {
    padding: 6px 20px;
    font-size: 14px;
  }

  .form-item-custom {
    margin-bottom: 16px;
  }

  .input-custom .el-input__inner {
    height: 46px;
    line-height: 46px;
    font-size: 14px;
    padding-left: 42px;
  }

  .input-prefix-icon {
    line-height: 46px;
    font-size: 17px;
  }

  .input-captcha {
    width: 56%;
  }

  .input-captcha .el-input__inner {
    height: 46px;
    line-height: 46px;
    font-size: 14px;
    padding-left: 42px;
  }

  .captcha-box {
    height: 46px;
    width: 44%;
  }

  .login-btn {
    height: 48px;
    font-size: 16px;
    letter-spacing: 3px;
    border-radius: 10px;
  }

  .form-options {
    margin-bottom: 16px;
  }

  .form-footer {
    padding-top: 2px;
  }

  .footer-text,
  .footer-link {
    font-size: 13px;
  }

  .login-copyright {
    margin-top: 22px;
    font-size: 11px;
  }
}

/* ==================== 平板适配 (>= 768px) ==================== */
@media (min-width: 768px) {
  .login-card {
    padding: 44px 36px 32px;
    border-radius: 24px;
  }

  .brand-title {
    font-size: 26px;
  }

  .login-btn {
    height: 52px;
    font-size: 18px;
  }

  .input-custom .el-input__inner,
  .input-captcha .el-input__inner,
  .captcha-box {
    height: 52px;
  }

  .input-prefix-icon {
    line-height: 52px;
  }
}

/* ==================== 桌面端适配 (>= 1024px) ==================== */
@media (min-width: 1024px) {
  .login-container {
    max-width: 440px;
  }

  .login-card {
    padding: 48px 40px 36px;
  }

  .brand-title {
    font-size: 28px;
  }

  .brand-subtitle {
    font-size: 15px;
  }

  .input-custom .el-input__inner,
  .input-captcha .el-input__inner,
  .captcha-box {
    height: 54px;
  }

  .input-prefix-icon {
    line-height: 54px;
    font-size: 20px;
  }

  .login-btn {
    height: 54px;
    font-size: 18px;
  }
}

/* ==================== 超小屏 (< 360px) ==================== */
@media (max-width: 359px) {
  .login-page {
    padding: 14px 10px;
  }

  .login-card {
    padding: 24px 16px 18px;
    border-radius: 16px;
  }

  .brand-icon {
    width: 52px;
    height: 52px;
  }

  .brand-title {
    font-size: 20px;
  }

  .brand-subtitle {
    font-size: 11px;
    letter-spacing: 2px;
  }

  .mode-tab {
    padding: 5px 14px;
    font-size: 13px;
  }

  .mode-tabs {
    margin-bottom: 18px;
  }

  .input-custom .el-input__inner,
  .input-captcha .el-input__inner,
  .captcha-box {
    height: 42px;
    font-size: 13px;
  }

  .input-custom .el-input__inner {
    padding-left: 38px;
  }

  .input-prefix-icon {
    line-height: 42px;
    font-size: 15px;
  }

  .login-btn {
    height: 44px;
    font-size: 15px;
    letter-spacing: 2px;
    border-radius: 10px;
  }

  .input-captcha {
    width: 55%;
  }

  .captcha-box {
    width: 45%;
  }

  .captcha-tip {
    font-size: 10px;
  }

  .bg-blob-1 {
    width: 150px;
    height: 150px;
  }

  .bg-blob-2 {
    width: 120px;
    height: 120px;
  }

  .bg-blob-3 {
    width: 90px;
    height: 90px;
  }

  .bg-dots {
    background-size: 20px 20px;
  }
}
</style>
