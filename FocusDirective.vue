<template>
  <div>
    <h2>Vue自定义聚焦指令示例</h2>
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
      type="text" 
      v-focus="{ delay: 2000 }"
      placeholder="这个输入框会在2秒后获得焦点"
    />
  </div>
</template>

<script>
export default {
  name: 'FocusDirective',
  directives: {
    focus: {
      mounted(el, binding) {
        // 检查元素是否为输入框或可聚焦元素
        if (el && typeof el.focus === 'function') {
          const delay = binding.value?.delay || 0;
          // 如果有延迟设置，则延迟后聚焦
          if (delay > 0) {
            setTimeout(() => {
              el.focus();
            }, delay);
          } else {
            // 立即聚焦
            el.focus();
          }
        }
      }
    }
  }
}
</script>

<style scoped>
input {
  padding: 10px;
  margin: 10px 0;
  border: 2px solid #42b983;
  border-radius: 4px;
  font-size: 16px;
}

input:focus {
  outline: none;
  border-color: #35495e;
  box-shadow: 0 0 5px rgba(53, 73, 94, 0.5);
}
</style>