<template>
  <div class="data-component">
    <h2>Datos Cargados</h2>
    <div v-if="loading">Cargando...</div>
    <div v-else-if="error">Error: {{ error }}</div>
    <div v-else>
      <ul>
        <li v-for="item in dataList" :key="item.id">
          {{ item.name }} - {{ item.description }}
        </li>
      </ul>
    </div>
  </div>
</template>

<script>
export default {
  name: 'MyDataComponent',
  data() {
    return {
      dataList: [],
      loading: true,
      error: null
    }
  },
  async created() {
    try {
      // Simulación de carga de datos
      const response = await this.fetchDataFromAPI();
      this.dataList = response;
    } catch (err) {
      this.error = err.message;
    } finally {
      this.loading = false;
    }
  },
  methods: {
    // Método simulado para obtener datos
    fetchDataFromAPI() {
      // En una aplicación real, esto sería una llamada a una API real
      return new Promise((resolve) => {
        setTimeout(() => {
          resolve([
            { id: 1, name: 'Elemento 1', description: 'Descripción del elemento 1' },
            { id: 2, name: 'Elemento 2', description: 'Descripción del elemento 2' },
            { id: 3, name: 'Elemento 3', description: 'Descripción del elemento 3' }
          ]);
        }, 1000);
      });
    }
  }
}
</script>

<style scoped>
.data-component {
  padding: 20px;
}

ul {
  list-style-type: none;
  padding: 0;
}

li {
  padding: 8px;
  margin: 4px 0;
  background-color: #f0f0f0;
  border-radius: 4px;
}
</style>