<template>
  <div>
    <h2>Vue Focus Input Directive Example</h2>
    <input v-focus type="text" placeholder="This input will be focused on mount" />
    <br><br>
    <input type="text" placeholder="This input won't be focused" />
    <br><br>
    <input v-focus-delay="1000" type="text" placeholder="This input will be focused after a delay" />
  </div>
</template>

<script>
export default {
  name: 'FocusInputDirective',
  directives: {
    // Custom directive for focusing an element
    focus: {
      mounted(el) {
        el.focus();
      }
    },
    // Custom directive for focusing an element after a delay
    focusDelay: {
      mounted(el, binding) {
        setTimeout(() => {
          el.focus();
        }, binding.value || 0);
      }
    }
  }
}
</script>

<style scoped>
input {
  padding: 8px;
  margin: 5px;
  border: 1px solid #ccc;
  border-radius: 4px;
}
</style>