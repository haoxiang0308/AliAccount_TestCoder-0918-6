<template>
  <div>
    <h1>Vue 自定义聚焦指令演示</h1>
    <p>下面的输入框使用了自定义的v-focus指令，页面加载时会自动获取焦点</p>
    <input v-focus type="text" placeholder="页面加载时自动聚焦的输入框" />
    <br><br>
    <input type="text" placeholder="普通输入框" />
  </div>
</template>

<script>
export default {
  name: 'RandomFocusDirective',
  directives: {
    // 自定义聚焦指令
    focus: {
      // 在绑定元素的父组件被挂载后调用
      mounted(el) {
        // 聚焦元素
        el.focus();
      }
    }
  }
}
</script>

<style scoped>
div {
  padding: 20px;
  text-align: center;
}
input {
  padding: 10px;
  font-size: 16px;
  border: 2px solid #42b983;
  border-radius: 4px;
  margin: 10px;
}
</style>