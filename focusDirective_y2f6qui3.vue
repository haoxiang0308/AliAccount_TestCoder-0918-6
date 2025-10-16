<template>
  <div>
    <h2>Vue 自定义聚焦指令示例</h2>
    <input v-focus type="text" placeholder="这个输入框会在页面加载时自动聚焦">
    <br><br>
    <input type="text" placeholder="这个输入框不会自动聚焦">
    <br><br>
    <input v-focus-once type="text" placeholder="这个输入框只在第一次渲染时聚焦">
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveDemo',
  directives: {
    // 自定义聚焦指令
    focus: {
      mounted(el) {
        el.focus();
      }
    },
    // 只执行一次的聚焦指令（使用 binding.value 控制是否聚焦）
    focusOnce: {
      mounted(el, binding) {
        if (binding.value !== false) {
          el.focus();
        }
      }
    }
  }
}
</script>

<style scoped>
div {
  padding: 20px;
  font-family: Arial, sans-serif;
}

input {
  padding: 8px;
  margin: 5px;
  border: 1px solid #ccc;
  border-radius: 4px;
}
</style>