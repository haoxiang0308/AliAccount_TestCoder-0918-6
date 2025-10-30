<template>
  <div class="login-form-container">
    <form @submit.prevent="onSubmit" class="login-form">
      <h2>Вход в систему</h2>
      
      <div class="form-group">
        <label for="email">Email:</label>
        <input 
          type="email" 
          id="email" 
          v-model="formData.email" 
          :class="{ 'error': errors.email }"
          required 
        />
        <span v-if="errors.email" class="error-message">{{ errors.email }}</span>
      </div>
      
      <div class="form-group">
        <label for="password">Пароль:</label>
        <input 
          type="password" 
          id="password" 
          v-model="formData.password" 
          :class="{ 'error': errors.password }"
          required 
        />
        <span v-if="errors.password" class="error-message">{{ errors.password }}</span>
      </div>
      
      <div class="form-group">
        <button type="submit" :disabled="isSubmitting" class="submit-btn">
          {{ isSubmitting ? 'Вход...' : 'Войти' }}
        </button>
      </div>
      
      <div v-if="loginError" class="error-message error-global">
        {{ loginError }}
      </div>
    </form>
  </div>
</template>

<script>
export default {
  name: 'LoginForm',
  data() {
    return {
      formData: {
        email: '',
        password: ''
      },
      errors: {},
      isSubmitting: false,
      loginError: ''
    }
  },
  methods: {
    validateForm() {
      const errors = {}
      
      if (!this.formData.email) {
        errors.email = 'Email обязателен'
      } else if (!this.validateEmail(this.formData.email)) {
        errors.email = 'Некорректный email'
      }
      
      if (!this.formData.password) {
        errors.password = 'Пароль обязателен'
      } else if (this.formData.password.length < 6) {
        errors.password = 'Пароль должен быть не менее 6 символов'
      }
      
      this.errors = errors
      return Object.keys(errors).length === 0
    },
    
    validateEmail(email) {
      const re = /^[^\s@]+@[^\s@]+\.[^\s@]+$/
      return re.test(email)
    },
    
    async onSubmit() {
      if (!this.validateForm()) {
        return
      }
      
      this.isSubmitting = true
      this.loginError = ''
      
      try {
        // Here would be the actual login logic
        // For example: await this.$http.post('/api/login', this.formData)
        await new Promise(resolve => setTimeout(resolve, 1000)) // Simulating API call
        
        console.log('Login successful', this.formData)
        // Redirect or update parent component as needed
        this.$emit('login-success', this.formData)
      } catch (error) {
        this.loginError = 'Ошибка входа. Проверьте данные и попробуйте снова.'
        console.error('Login error:', error)
      } finally {
        this.isSubmitting = false
      }
    }
  }
}
</script>

<style scoped>
.login-form-container {
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 100vh;
  background-color: #f5f5f5;
}

.login-form {
  background: white;
  padding: 2rem;
  border-radius: 8px;
  box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
  width: 100%;
  max-width: 400px;
}

.login-form h2 {
  text-align: center;
  margin-bottom: 1.5rem;
  color: #333;
}

.form-group {
  margin-bottom: 1rem;
}

.form-group label {
  display: block;
  margin-bottom: 0.5rem;
  font-weight: bold;
  color: #555;
}

.form-group input {
  width: 100%;
  padding: 0.75rem;
  border: 1px solid #ddd;
  border-radius: 4px;
  font-size: 1rem;
  transition: border-color 0.3s;
  box-sizing: border-box;
}

.form-group input:focus {
  outline: none;
  border-color: #007bff;
}

.form-group input.error {
  border-color: #dc3545;
}

.error-message {
  color: #dc3545;
  font-size: 0.875rem;
  margin-top: 0.25rem;
  display: block;
}

.error-global {
  text-align: center;
  padding: 0.5rem;
  background-color: #f8d7da;
  border: 1px solid #f5c6cb;
  border-radius: 4px;
  margin-top: 1rem;
}

.submit-btn {
  width: 100%;
  padding: 0.75rem;
  background-color: #007bff;
  color: white;
  border: none;
  border-radius: 4px;
  font-size: 1rem;
  cursor: pointer;
  transition: background-color 0.3s;
}

.submit-btn:hover:not(:disabled) {
  background-color: #0056b3;
}

.submit-btn:disabled {
  background-color: #6c757d;
  cursor: not-allowed;
}
</style>