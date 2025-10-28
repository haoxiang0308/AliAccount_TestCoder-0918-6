<template>
  <div>
    <h2>Vue全局自定义聚焦指令示例</h2>
    <p>这个示例展示了如何创建一个全局可用的聚焦指令</p>
    <input 
      type="text" 
      v-focus 
      placeholder="这个输入框会在挂载时自动获得焦点"
    />
    <br><br>
    <input 
      type="text" 
      placeholder="这个输入框没有聚焦指令"
    />
    <br><br>
    <input 
      type="password" 
      v-focus 
      placeholder="密码输入框也会自动聚焦"
    />
    <br><br>
    <textarea 
      v-focus 
      rows="3" 
      cols="50"
      placeholder="文本区域也可以使用聚焦指令">
    </textarea>
  </div>
</template>

<script>
// 定义全局指令
export default {
  name: 'GlobalFocusDirective'
}

// 全局指令定义
export const focusDirective = {
  mounted(el, binding) {
    // 检查元素是否为可聚焦元素
    if (el && typeof el.focus === 'function') {
      // 可以通过binding参数传递配置
      const options = binding.value || {};
      const delay = options.delay || 0;
      
      if (delay > 0) {
        // 如果设置了延迟，则延迟后聚焦
        setTimeout(() => {
          el.focus();
        }, delay);
      } else {
        // 立即聚焦
        el.focus();
      }
    }
  },
  updated(el, binding) {
    // 如果需要在更新时重新聚焦，可以在此处实现
    if (binding.value?.refocus) {
      el.focus();
    }
  }
}

// 如果在main.js中使用，可以这样注册：
// app.directive('focus', focusDirective)
</script>

<style scoped>
div {
  padding: 20px;
}

input, textarea {
  display: block;
  width: 100%;
  max-width: 400px;
  padding: 10px;
  margin: 10px 0;
  border: 2px solid #42b983;
  border-radius: 4px;
  font-size: 16px;
}

input:focus, textarea:focus {
  outline: none;
  border-color: #35495e;
  box-shadow: 0 0 5px rgba(53, 73, 94, 0.5);
}

h2 {
  color: #2c3e50;
}
</style>