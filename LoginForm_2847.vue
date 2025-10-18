<template>
  <div class="login-form-container">
    <form @submit.prevent="handleSubmit" class="login-form">
      <h2>Вход</h2>
      
      <div class="form-group">
        <label for="email">Email:</label>
        <input 
          type="email" 
          id="email" 
          v-model="email" 
          required 
          placeholder="Введите ваш email"
        />
      </div>
      
      <div class="form-group">
        <label for="password">Пароль:</label>
        <input 
          type="password" 
          id="password" 
          v-model="password" 
          required 
          placeholder="Введите ваш пароль"
        />
      </div>
      
      <div class="form-group checkbox-group">
        <input 
          type="checkbox" 
          id="remember" 
          v-model="rememberMe"
        />
        <label for="remember">Запомнить меня</label>
      </div>
      
      <button type="submit" :disabled="!isValid" class="submit-btn">
        Войти
      </button>
      
      <div class="form-footer">
        <a href="#" @click.prevent="handleForgotPassword">Забыли пароль?</a>
        <p>или</p>
        <a href="#" @click.prevent="handleRegister">Создать аккаунт</a>
      </div>
    </form>
    
    <div v-if="errorMessage" class="error-message">
      {{ errorMessage }}
    </div>
  </div>
</template>

<script>
export default {
  name: 'LoginForm',
  data() {
    return {
      email: '',
      password: '',
      rememberMe: false,
      errorMessage: ''
    }
  },
  computed: {
    isValid() {
      // Проверяем, что email и пароль заполнены
      const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/
      return emailRegex.test(this.email) && this.password.length >= 6
    }
  },
  methods: {
    async handleSubmit() {
      // Очищаем предыдущую ошибку
      this.errorMessage = ''
      
      try {
        // Здесь будет логика для отправки данных на сервер
        console.log('Попытка входа с:', { 
          email: this.email, 
          password: this.password, 
          rememberMe: this.rememberMe 
        })
        
        // Имитация асинхронного запроса
        await new Promise(resolve => setTimeout(resolve, 1000))
        
        // Пример обработки успешного входа
        alert(`Успешный вход! Добро пожаловать, ${this.email}`)
        
      } catch (error) {
        this.errorMessage = 'Ошибка входа. Пожалуйста, проверьте данные и попробуйте снова.'
        console.error('Ошибка входа:', error)
      }
    },
    handleForgotPassword() {
      // Логика восстановления пароля
      console.log('Восстановление пароля')
      alert('Функция восстановления пароля')
    },
    handleRegister() {
      // Логика регистрации
      console.log('Регистрация нового пользователя')
      alert('Функция регистрации')
    }
  }
}
</script>

<style scoped>
.login-form-container {
  max-width: 400px;
  margin: 50px auto;
  padding: 20px;
  border: 1px solid #ddd;
  border-radius: 8px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

.login-form h2 {
  text-align: center;
  margin-bottom: 20px;
  color: #333;
}

.form-group {
  margin-bottom: 15px;
}

.form-group label {
  display: block;
  margin-bottom: 5px;
  font-weight: bold;
  color: #555;
}

.form-group input[type="email"],
.form-group input[type="password"] {
  width: 100%;
  padding: 10px;
  border: 1px solid #ccc;
  border-radius: 4px;
  box-sizing: border-box;
}

.checkbox-group {
  display: flex;
  align-items: center;
}

.checkbox-group input[type="checkbox"] {
  margin-right: 8px;
}

.submit-btn {
  width: 100%;
  padding: 12px;
  background-color: #007bff;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  font-size: 16px;
}

.submit-btn:hover:not(:disabled) {
  background-color: #0056b3;
}

.submit-btn:disabled {
  background-color: #cccccc;
  cursor: not-allowed;
}

.form-footer {
  margin-top: 15px;
  text-align: center;
}

.form-footer a {
  color: #007bff;
  text-decoration: none;
}

.form-footer a:hover {
  text-decoration: underline;
}

.form-footer p {
  margin: 10px 0;
}

.error-message {
  margin-top: 15px;
  padding: 10px;
  background-color: #f8d7da;
  color: #721c24;
  border: 1px solid #f5c6cb;
  border-radius: 4px;
  text-align: center;
}
</style>