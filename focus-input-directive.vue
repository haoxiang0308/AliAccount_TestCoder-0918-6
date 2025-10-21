<template>
  <div class="focus-directive-demo">
    <h2>Vue 自定义聚焦指令示例</h2>
    <input v-focus type="text" placeholder="这个输入框会自动获得焦点" />
    <br><br>
    <input type="text" placeholder="这个输入框没有自动聚焦" />
    <br><br>
    <input v-focus="{ delay: 2000 }" type="text" placeholder="这个输入框会在2秒后获得焦点" />
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveDemo',
  directives: {
    // 定义自定义聚焦指令
    focus: {
      // 当被绑定的元素插入到 DOM 中时……
      mounted(el, binding) {
        // 聚焦元素
        if (binding.value && binding.value.delay) {
          // 如果指令有值且包含延迟参数，则延迟聚焦
          setTimeout(() => {
            el.focus();
          }, binding.value.delay);
        } else {
          // 否则立即聚焦
          el.focus();
        }
      },
      // 指令所在组件的 VNode 更新时调用
      updated(el, binding) {
        // 在某些情况下，可能需要再次聚焦
        if (binding.value?.reFocus) {
          el.focus();
        }
      }
    }
  }
}
</script>

<style scoped>
.focus-directive-demo {
  padding: 20px;
  font-family: Arial, sans-serif;
}

input {
  padding: 10px;
  margin: 10px 0;
  border: 1px solid #ccc;
  border-radius: 4px;
  width: 300px;
}

input:focus {
  outline: 2px solid #409eff;
  border-color: #409eff;
}
</style>