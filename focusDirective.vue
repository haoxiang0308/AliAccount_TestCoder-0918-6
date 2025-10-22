<template>
  <div>
    <h2>Vue自定义指令示例 - 聚焦输入框</h2>
    <input v-focus type="text" placeholder="这个输入框会自动获得焦点" />
    <br><br>
    <input type="text" placeholder="这个输入框不会自动获得焦点" />
    <br><br>
    <input v-focus-on-demand type="text" placeholder="点击按钮后这个输入框会获得焦点" />
    <button @click="focusInput">聚焦输入框</button>
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveExample',
  directives: {
    // 全局聚焦指令
    focus: {
      mounted(el) {
        el.focus();
      }
    },
    // 按需聚焦指令
    focusOnDemand: {
      mounted(el) {
        // 初始不聚焦
      },
      updated(el, binding) {
        if (binding.value) {
          el.focus();
        }
      }
    }
  },
  data() {
    return {
      shouldFocus: false
    };
  },
  methods: {
    focusInput() {
      this.shouldFocus = true;
    }
  },
  watch: {
    shouldFocus(newVal) {
      if (newVal) {
        // 触发指令更新
        this.$nextTick(() => {
          this.shouldFocus = false;
        });
      }
    }
  }
};
</script>

<style scoped>
div {
  padding: 20px;
  font-family: Arial, sans-serif;
}

input {
  padding: 8px;
  margin: 10px 0;
  border: 1px solid #ccc;
  border-radius: 4px;
}

button {
  padding: 8px 16px;
  background-color: #007bff;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  margin-left: 10px;
}

button:hover {
  background-color: #0056b3;
}
</style>