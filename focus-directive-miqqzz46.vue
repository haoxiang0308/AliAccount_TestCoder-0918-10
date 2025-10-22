<template>
  <div class="container">
    <h1>Vue Custom Focus Directive Example</h1>
    <p>The first input below will automatically receive focus when the component mounts.</p>
    
    <div class="input-group">
      <label for="auto-focus">Auto-focused input:</label>
      <input id="auto-focus" v-focus type="text" placeholder="This input is focused automatically" />
    </div>
    
    <div class="input-group">
      <label for="normal-input">Normal input:</label>
      <input id="normal-input" type="text" placeholder="This input is not focused automatically" />
    </div>
    
    <div class="input-group">
      <label for="delayed-focus">Delayed focus input:</label>
      <input id="delayed-focus" v-focus.delayed type="text" placeholder="This input gets focus after a delay" />
    </div>
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveComponent',
  directives: {
    focus: {
      // Directive definition for Vue 3
      mounted(el, binding) {
        // Check if the delayed modifier is present
        if (binding.modifiers.delayed) {
          // Focus the element after a delay
          setTimeout(() => {
            el.focus();
          }, 1000);
        } else {
          // Focus the element immediately
          el.focus();
        }
      }
    }
  }
}
</script>

<style scoped>
.container {
  max-width: 600px;
  margin: 0 auto;
  padding: 20px;
  font-family: Arial, sans-serif;
}

h1 {
  color: #2c3e50;
  text-align: center;
}

.input-group {
  margin: 20px 0;
}

label {
  display: block;
  margin-bottom: 5px;
  font-weight: bold;
  color: #34495e;
}

input {
  width: 100%;
  padding: 12px;
  border: 2px solid #ddd;
  border-radius: 4px;
  font-size: 16px;
  transition: border-color 0.3s;
  box-sizing: border-box;
}

input:focus {
  border-color: #3498db;
  outline: none;
  box-shadow: 0 0 5px rgba(52, 152, 219, 0.5);
}
</style>