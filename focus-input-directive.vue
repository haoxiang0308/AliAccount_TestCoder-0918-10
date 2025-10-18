<template>
  <div>
    <h2>Vue自定义指令 - 自动聚焦输入框示例</h2>
    <input v-focus type="text" placeholder="这个输入框会自动获得焦点" />
    <br><br>
    <input type="text" placeholder="这个输入框不会自动获得焦点" />
  </div>
</template>

<script>
export default {
  name: 'FocusInputDirective',
  directives: {
    // 定义名为 'focus' 的自定义指令
    focus: {
      // 当被绑定的元素挂载到DOM时...
      mounted(el) {
        // 聚焦元素
        el.focus();
      }
    }
  },
  // 也可以在组件外部定义全局指令
  // mounted() {
  //   // 如果需要在组件内使用生命周期钩子来聚焦
  //   this.$nextTick(() => {
  //     this.$el.querySelector('input').focus();
  //   });
  // }
}
</script>

<style scoped>
div {
  padding: 20px;
  font-family: Arial, sans-serif;
}

input {
  padding: 10px;
  margin: 10px 0;
  border: 2px solid #ccc;
  border-radius: 4px;
  font-size: 16px;
}

input:focus {
  border-color: #42b983;
  outline: none;
}
</style>