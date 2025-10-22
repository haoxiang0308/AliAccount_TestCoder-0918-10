import { createApp } from 'vue'
import FocusDirectiveUsage from './focus-directive-usage.vue'

// Define a global focus directive
const focusDirective = {
  mounted(el, binding) {
    if (binding.modifiers.later) {
      setTimeout(() => {
        el.focus();
      }, 1000);
    } else {
      el.focus();
    }
  }
}

const app = createApp(FocusDirectiveUsage);

// Register the directive globally
app.directive('focus', focusDirective);

// Mount the app
app.mount('#app');