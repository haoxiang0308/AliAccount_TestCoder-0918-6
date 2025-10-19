<template>
  <div class="container">
    <h2>Vue 自定义聚焦指令示例</h2>
    <form>
      <div class="form-group">
        <label>用户名:</label>
        <input v-focus type="text" class="form-control" placeholder="请输入用户名" />
      </div>
      <div class="form-group">
        <label>密码:</label>
        <input type="password" class="form-control" placeholder="请输入密码" />
      </div>
      <div class="form-group">
        <label>邮箱:</label>
        <input v-focus-delay="1000" type="email" class="form-control" placeholder="延迟1秒后聚焦" />
      </div>
    </form>
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveComponent',
  directives: {
    // 基础聚焦指令
    focus: {
      mounted(el) {
        // 在元素挂载后立即聚焦
        setTimeout(() => {
          el.focus();
        }, 0);
      }
    },
    // 延迟聚焦指令
    focusDelay: {
      mounted(el, binding) {
        // 根据绑定的值延迟指定时间后聚焦
        const delay = binding.value || 500;
        setTimeout(() => {
          el.focus();
        }, delay);
      }
    }
  }
}
</script>

<style scoped>
.container {
  max-width: 400px;
  margin: 50px auto;
  padding: 20px;
  border: 1px solid #ddd;
  border-radius: 8px;
  box-shadow: 0 2px 10px rgba(0,0,0,0.1);
}

.form-group {
  margin-bottom: 15px;
}

label {
  display: block;
  margin-bottom: 5px;
  font-weight: bold;
}

.form-control {
  width: 100%;
  padding: 10px;
  border: 1px solid #ccc;
  border-radius: 4px;
  box-sizing: border-box;
}

.form-control:focus {
  outline: none;
  border-color: #007bff;
  box-shadow: 0 0 0 2px rgba(0,123,255,0.25);
}
</style>