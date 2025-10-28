<template>
  <div>
    <h2>Vue高级自定义聚焦指令示例</h2>
    <p>这个示例展示了功能更丰富的聚焦指令</p>
    
    <div class="example-section">
      <h3>基本聚焦</h3>
      <input 
        type="text" 
        v-advanced-focus 
        placeholder="基本聚焦 - 页面加载时自动聚焦"
      />
    </div>
    
    <div class="example-section">
      <h3>带延迟的聚焦</h3>
      <input 
        type="text" 
        v-advanced-focus="{ delay: 1500 }"
        placeholder="延迟1.5秒后聚焦"
      />
    </div>
    
    <div class="example-section">
      <h3>选择文本</h3>
      <input 
        type="text" 
        v-advanced-focus="{ select: true, value: '预填充的文本' }"
        placeholder="聚焦并选中所有文本"
      />
    </div>
    
    <div class="example-section">
      <h3>条件聚焦</h3>
      <button @click="shouldFocus = !shouldFocus">
        切换聚焦状态: {{ shouldFocus ? '开启' : '关闭' }}
      </button>
      <input 
        type="text" 
        v-advanced-focus="shouldFocus"
        placeholder="根据条件决定是否聚焦"
      />
    </div>
    
    <div class="example-section">
      <h3>聚焦后回调</h3>
      <input 
        type="text" 
        v-advanced-focus="{ callback: onFocusCallback }"
        placeholder="聚焦后执行回调函数"
      />
      <p v-if="callbackMessage" class="callback-message">{{ callbackMessage }}</p>
    </div>
  </div>
</template>

<script>
export default {
  name: 'AdvancedFocusDirective',
  data() {
    return {
      shouldFocus: true,
      callbackMessage: ''
    }
  },
  methods: {
    onFocusCallback() {
      this.callbackMessage = '输入框已获得焦点！回调函数已执行。';
      setTimeout(() => {
        this.callbackMessage = '';
      }, 2000);
    }
  },
  directives: {
    advancedFocus: {
      mounted(el, binding) {
        const options = typeof binding.value === 'object' ? binding.value : { enabled: binding.value !== false };
        
        // 默认选项
        const config = {
          enabled: true,
          delay: 0,
          select: false,
          value: null,
          callback: null,
          ...options
        };
        
        // 只有在启用时才进行聚焦
        if (config.enabled !== false) {
          const focusAction = () => {
            // 检查元素是否为可聚焦元素
            if (el && typeof el.focus === 'function') {
              // 设置值（如果提供）
              if (config.value !== null && el.value !== config.value) {
                el.value = config.value;
              }
              
              // 执行聚焦
              el.focus();
              
              // 如果需要选择文本
              if (config.select && typeof el.select === 'function') {
                el.select();
              }
              
              // 执行回调函数
              if (typeof config.callback === 'function') {
                config.callback();
              }
            }
          };
          
          // 根据延迟设置聚焦
          if (config.delay > 0) {
            setTimeout(focusAction, config.delay);
          } else {
            focusAction();
          }
        }
      },
      updated(el, binding) {
        // 当绑定值更新时，可以重新处理聚焦逻辑
        const oldValue = binding.oldValue;
        const newValue = binding.value;
        
        // 如果值从false变为true，尝试聚焦
        if (!oldValue && newValue) {
          const options = typeof newValue === 'object' ? newValue : {};
          const delay = options.delay || 0;
          
          setTimeout(() => {
            if (el && typeof el.focus === 'function') {
              el.focus();
              if (options.select && typeof el.select === 'function') {
                el.select();
              }
            }
          }, delay);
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

.example-section {
  margin-bottom: 30px;
  padding: 15px;
  border: 1px solid #e0e0e0;
  border-radius: 5px;
  background-color: #f9f9f9;
}

h2 {
  color: #2c3e50;
  margin-bottom: 20px;
}

h3 {
  color: #34495e;
  margin-bottom: 10px;
}

input, button {
  padding: 10px;
  margin: 5px 0;
  border: 2px solid #3498db;
  border-radius: 4px;
  font-size: 16px;
}

input {
  width: 100%;
  max-width: 400px;
}

button {
  background-color: #3498db;
  color: white;
  cursor: pointer;
}

button:hover {
  background-color: #2980b9;
}

input:focus {
  outline: none;
  border-color: #e74c3c;
  box-shadow: 0 0 5px rgba(231, 76, 60, 0.5);
}

.callback-message {
  color: #27ae60;
  font-weight: bold;
  margin-top: 10px;
}
</style>