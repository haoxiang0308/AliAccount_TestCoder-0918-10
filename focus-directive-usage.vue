<template>
  <div>
    <h1>Vue Focus Directive Global Usage Example</h1>
    <input v-focus type="text" placeholder="This input will be focused automatically" />
    <br><br>
    <input v-focus.later type="text" placeholder="This input will be focused after a delay" />
    <br><br>
    <input type="text" placeholder="This input will not be focused" />
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveUsage'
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