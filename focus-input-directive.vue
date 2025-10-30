<template>
  <div>
    <h2>Vue自定义指令示例 - 聚焦输入框</h2>
    <input 
      v-focus 
      type="text" 
      placeholder="这个输入框会自动获得焦点"
    />
    <br><br>
    <input 
      type="text" 
      placeholder="这个输入框没有使用指令"
    />
  </div>
</template>

<script>
export default {
  name: 'FocusInputDemo',
  directives: {
    // 定义自定义指令
    focus: {
      // 当被绑定的元素插入到 DOM 中时...
      mounted(el) {
        // 聚焦元素
        el.focus()
      }
    }
  }
}
</script>

<style scoped>
input {
  padding: 8px;
  margin: 5px;
  border: 1px solid #ccc;
  border-radius: 4px;
}
</style>