<template>
  <div class="app">
    <h1>Vue自定义聚焦指令示例</h1>
    <input 
      v-focus 
      type="text" 
      placeholder="这个输入框会自动获得焦点" 
      class="focus-input"
    />
    <br><br>
    <input 
      type="text" 
      placeholder="这个输入框不会自动获得焦点" 
      class="normal-input"
    />
    <br><br>
    <input 
      v-focus="shouldFocus"
      type="text" 
      placeholder="条件聚焦输入框" 
      class="conditional-input"
    />
    <br><br>
    <button @click="toggleFocus">切换条件聚焦</button>
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveExample',
  data() {
    return {
      shouldFocus: true
    }
  },
  methods: {
    toggleFocus() {
      this.shouldFocus = !this.shouldFocus;
    }
  },
  directives: {
    // 自定义聚焦指令
    focus: {
      mounted(el, binding) {
        // 元素挂载到DOM后聚焦
        if (binding.value !== false) {
          el.focus();
        }
      },
      updated(el, binding) {
        // 每次更新时根据绑定值决定是否聚焦
        if (binding.value) {
          el.focus();
        } else {
          el.blur();
        }
      }
    }
  }
}
</script>

<style scoped>
.app {
  padding: 20px;
  font-family: Arial, sans-serif;
  max-width: 500px;
  margin: 0 auto;
}

.focus-input, .normal-input, .conditional-input {
  padding: 10px;
  margin: 10px 0;
  width: 300px;
  border: 2px solid #ccc;
  border-radius: 4px;
}

.focus-input:focus, .conditional-input:focus {
  border-color: #42b983;
  outline: none;
  box-shadow: 0 0 5px rgba(66, 185, 131, 0.5);
}

button {
  padding: 10px 15px;
  background-color: #42b983;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}
</style>