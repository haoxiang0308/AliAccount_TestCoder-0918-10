<template>
  <div class="focus-directive-demo">
    <h2>Vue自定义聚焦指令示例</h2>
    <input 
      v-focus 
      type="text" 
      placeholder="这个输入框会自动获得焦点" 
      class="focus-input"
    />
    <br><br>
    <input 
      type="text" 
      placeholder="这个输入框没有自动聚焦" 
      class="normal-input"
    />
    <br><br>
    <input 
      v-focus="focusCondition" 
      type="text" 
      placeholder="条件聚焦的输入框" 
      class="conditional-input"
    />
    <br><br>
    <button @click="toggleFocus">切换条件聚焦</button>
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveDemo',
  data() {
    return {
      focusCondition: true
    }
  },
  methods: {
    toggleFocus() {
      this.focusCondition = !this.focusCondition;
      // 重新应用指令以看到效果
      if (this.focusCondition) {
        this.$nextTick(() => {
          const conditionalInput = document.querySelector('.conditional-input');
          if (conditionalInput) {
            conditionalInput.focus();
          }
        });
      }
    }
  },
  directives: {
    // 自定义聚焦指令
    focus: {
      // 当被绑定的元素挂载到DOM中时...
      mounted(el, binding) {
        // 聚焦元素
        if (binding.value !== false) {
          el.focus();
        }
      },
      // 每次更新时...
      updated(el, binding) {
        if (binding.value) {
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

.focus-input, .normal-input, .conditional-input {
  padding: 10px;
  margin: 10px 0;
  width: 300px;
  border: 2px solid #ccc;
  border-radius: 4px;
}

.focus-input:focus, .conditional-input:focus {
  border-color: #007bff;
  outline: none;
  box-shadow: 0 0 5px rgba(0, 123, 255, 0.5);
}
</style>