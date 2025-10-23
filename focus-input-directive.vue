<template>
  <div>
    <h2>Vue Focus Input Directive Example</h2>
    <input v-focus type="text" placeholder="This input will be focused on mount" />
    <br><br>
    <input type="text" placeholder="This input won't be focused automatically" />
  </div>
</template>

<script>
export default {
  name: 'FocusInputDirective',
  directives: {
    focus: {
      // Directive definition
      mounted(el) {
        el.focus();
      }
    }
  },
  // Alternative: Global directive registration (uncomment to use)
  /*
  mounted() {
    // Register the directive globally if needed
    this.$nextTick(() => {
      // This is just for demonstration - in practice, global registration
      // would happen in the main app file
    });
  }
  */
}
</script>

<style scoped>
div {
  padding: 20px;
  font-family: Arial, sans-serif;
}
input {
  padding: 8px;
  margin: 5px;
  border: 1px solid #ccc;
  border-radius: 4px;
}
</style>