<template>
  <div class="container">
    <h2>Vue自定义指令 - 自动聚焦输入框示例</h2>
    <p>第一个输入框使用了自定义的v-focus指令，会自动获得焦点</p>
    <input v-focus type="text" placeholder="这个输入框会自动获得焦点" />
    <br><br>
    <input type="text" placeholder="这个输入框不会自动获得焦点" />
    <br><br>
    <input v-focus="shouldFocus" type="text" placeholder="条件聚焦输入框" />
    <br><br>
    <button @click="toggleFocus">切换条件聚焦状态</button>
  </div>
</template>

<script>
export default {
  name: 'RandomFocusDirective',
  data() {
    return {
      shouldFocus: true
    };
  },
  methods: {
    toggleFocus() {
      this.shouldFocus = !this.shouldFocus;
    }
  },
  directives: {
    // 定义名为 'focus' 的自定义指令
    focus: {
      // 当被绑定的元素挂载到DOM时...
      mounted(el, binding) {
        // 检查绑定值，如果为false则不聚焦
        if (binding.value !== false) {
          // 使用 nextTick 确保DOM已更新
          this.$nextTick(() => {
            el.focus();
          });
        }
      },
      // 当指令的绑定值更新时触发
      updated(el, binding) {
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
.container {
  padding: 20px;
  font-family: Arial, sans-serif;
  max-width: 600px;
  margin: 0 auto;
}

input {
  padding: 10px;
  margin: 10px 0;
  border: 2px solid #ccc;
  border-radius: 4px;
  font-size: 16px;
  width: 100%;
  box-sizing: border-box;
}

input:focus {
  border-color: #42b983;
  outline: none;
}

button {
  padding: 10px 15px;
  background-color: #42b983;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  font-size: 16px;
}

button:hover {
  background-color: #359c6d;
}
</style>