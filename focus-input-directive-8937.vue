<template>
  <div>
    <h2>Vue Focus Input Directive Example</h2>
    <input 
      v-focus 
      type="text" 
      placeholder="This input will be automatically focused" 
    />
    <br><br>
    <input 
      type="text" 
      placeholder="This input will not be focused automatically" 
    />
  </div>
</template>

<script>
export default {
  name: 'FocusInputDirective',
  directives: {
    // 定义名为 'focus' 的自定义指令
    focus: {
      // 当被绑定的元素插入到 DOM 中时……
      mounted(el) {
        // 聚焦元素
        el.focus()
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

input {
  padding: 10px;
  margin: 10px 0;
  border: 2px solid #ccc;
  border-radius: 4px;
  font-size: 16px;
}

input:focus {
  border-color: #409eff;
  outline: none;
}
</style>