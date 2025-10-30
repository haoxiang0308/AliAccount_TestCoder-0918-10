<template>
  <div>
    <h2>Filtro de Lista em Vue</h2>
    
    <input v-model="searchTerm" placeholder="Filtrar itens..." />
    
    <ul>
      <li v-for="item in filteredItems" :key="item.id">
        {{ item.name }} - {{ item.category }}
      </li>
    </ul>
    
    <button @click="saveFilteredItems">Salvar Lista Filtrada</button>
  </div>
</template>

<script>
export default {
  name: 'VueFilterExample',
  data() {
    return {
      searchTerm: '',
      items: [
        { id: 1, name: 'Maçã', category: 'Fruta', price: 2.50 },
        { id: 2, name: 'Carro', category: 'Veículo', price: 30000 },
        { id: 3, name: 'Banana', category: 'Fruta', price: 1.80 },
        { id: 4, name: 'Casa', category: 'Imóvel', price: 250000 },
        { id: 5, name: 'Laranja', category: 'Fruta', price: 2.00 },
        { id: 6, name: 'Moto', category: 'Veículo', price: 8000 },
        { id: 7, name: 'Pera', category: 'Fruta', price: 3.00 }
      ]
    }
  },
  computed: {
    filteredItems() {
      // Propriedade computada que filtra a lista com base no termo de busca
      return this.items.filter(item => 
        item.name.toLowerCase().includes(this.searchTerm.toLowerCase()) ||
        item.category.toLowerCase().includes(this.searchTerm.toLowerCase())
      )
    }
  },
  methods: {
    saveFilteredItems() {
      // Função para salvar a lista filtrada em um arquivo com nome aleatório
      const filteredData = JSON.stringify(this.filteredItems, null, 2);
      const blob = new Blob([filteredData], { type: 'application/json' });
      
      // Gerar nome aleatório para o arquivo
      const randomName = 'filtered-items-' + Math.random().toString(36).substring(2, 10) + '.json';
      
      const url = URL.createObjectURL(blob);
      const a = document.createElement('a');
      a.href = url;
      a.download = randomName;
      document.body.appendChild(a);
      a.click();
      
      // Limpar o elemento após o download
      setTimeout(() => {
        document.body.removeChild(a);
        URL.revokeObjectURL(url);
      }, 100);
    }
  }
}
</script>

<style>
ul {
  list-style-type: none;
  padding: 0;
}

li {
  padding: 8px;
  margin: 4px 0;
  background-color: #f5f5f5;
  border-radius: 4px;
}

input {
  padding: 8px;
  margin-bottom: 16px;
  width: 100%;
  box-sizing: border-box;
}

button {
  padding: 10px 15px;
  background-color: #4CAF50;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}

button:hover {
  background-color: #45a049;
}
</style>