<template>
  <div>
    <h1>Vue Focus Directive Example</h1>
    <input v-focus type="text" placeholder="This input will be focused automatically" />
    <br><br>
    <input type="text" placeholder="This input will not be focused automatically" />
    <br><br>
    <button @click="focusSecondInput">Focus Second Input</button>
    <input ref="secondInput" type="text" placeholder="Second input - focus with button" />
  </div>
</template>

<script>
// Define the focus directive globally
export default {
  name: 'FocusDirectiveExample',
  directives: {
    focus: {
      // Directive definition for Vue 3
      mounted(el) {
        el.focus();
      }
    }
  },
  methods: {
    focusSecondInput() {
      this.$refs.secondInput.focus();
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
}

input:focus {
  border-color: #42b983;
  outline: none;
}
</style>