// 全局注册Vue自定义聚焦指令
import { createApp } from 'vue';

// 定义聚焦指令
const focusDirective = {
  mounted(el) {
    el.focus();
  }
};

// 也可以创建一个更完整的聚焦指令，支持配置选项
const advancedFocusDirective = {
  mounted(el, binding) {
    // 检查是否有绑定值，决定是否聚焦
    if (binding.value !== false) {
      // 使用 nextTick 确保DOM已更新
      setTimeout(() => {
        el.focus();
      }, 0);
    }
  },
  updated(el, binding) {
    // 如果绑定值发生变化，根据新值决定是否聚焦
    if (binding.value) {
      setTimeout(() => {
        el.focus();
      }, 0);
    }
  }
};

// 导出指令
export { focusDirective, advancedFocusDirective };

// 使用示例：
// app.directive('focus', focusDirective);
// 或者
// app.directive('focus', advancedFocusDirective);

/*
在main.js中的使用示例：
import { createApp } from 'vue'
import App from './App.vue'
import { focusDirective } from './global-focus-directive.js'

const app = createApp(App);
app.directive('focus', focusDirective);
app.mount('#app');
*/