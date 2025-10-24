<template>
  <div class="focus-input-demo">
    <h2>Vue自定义指令 - 聚焦输入框示例</h2>
    <input 
      v-focus 
      type="text" 
      placeholder="这个输入框会在挂载时自动聚焦"
    />
    <br><br>
    <input 
      type="text" 
      placeholder="普通输入框"
    />
    <br><br>
    <input 
      v-focus="focusCondition" 
      type="text" 
      placeholder="条件聚焦输入框"
    />
    <br><br>
    <button @click="toggleFocusCondition">切换条件聚焦</button>
  </div>
</template>

<script>
export default {
  name: 'FocusInputDirective',
  directives: {
    // 定义自定义指令
    focus: {
      // 当被绑定的元素挂载到 DOM 中时……
      mounted(el, binding) {
        // 聚焦元素
        if (binding.value !== false) {
          el.focus();
        }
      },
      // 当指令的绑定值更新时触发（可选）
      updated(el, binding) {
        if (binding.value) {
          el.focus();
        }
      }
    }
  },
  data() {
    return {
      focusCondition: false
    }
  },
  methods: {
    toggleFocusCondition() {
      this.focusCondition = !this.focusCondition;
    }
  }
}
</script>

<style scoped>
.focus-input-demo {
  padding: 20px;
  font-family: Arial, sans-serif;
}

input {
  padding: 8px;
  margin: 5px;
  border: 1px solid #ccc;
  border-radius: 4px;
}

button {
  padding: 8px 15px;
  background-color: #007bff;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}

button:hover {
  background-color: #0056b3;
}
</style>