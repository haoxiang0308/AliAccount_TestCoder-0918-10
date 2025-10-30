// Exemplo de componente Vue com propriedade computada para filtrar uma lista
// e método para salvar em arquivo com nome aleatório

import { ref, computed } from 'vue'

export default {
  setup() {
    // Dados de exemplo
    const items = ref([
      { id: 1, name: 'Produto A', category: 'eletrônicos', price: 299.99 },
      { id: 2, name: 'Produto B', category: 'livros', price: 19.99 },
      { id: 3, name: 'Produto C', category: 'eletrônicos', price: 899.99 },
      { id: 4, name: 'Produto D', category: 'roupas', price: 49.99 },
      { id: 5, name: 'Produto E', category: 'livros', price: 29.99 }
    ])
    
    // Propriedade computada para filtrar itens por categoria
    const filteredItems = computed(() => {
      // Filtrar apenas itens com preço acima de 50
      return items.value.filter(item => item.price > 50)
    })
    
    // Propriedade computada para filtrar itens por categoria específica
    const electronicsItems = computed(() => {
      return items.value.filter(item => item.category === 'eletrônicos')
    })
    
    // Método para gerar nome de arquivo aleatório
    const generateRandomFileName = (extension = 'json') => {
      const timestamp = Date.now()
      const randomNum = Math.floor(Math.random() * 10000)
      return `filtered-data-${timestamp}-${randomNum}.${extension}`
    }
    
    // Método para salvar a lista filtrada em um arquivo
    const saveFilteredItemsToFile = (filteredData, filename = null) => {
      const fileName = filename || generateRandomFileName('json')
      const jsonData = JSON.stringify(filteredData, null, 2)
      const blob = new Blob([jsonData], { type: 'application/json' })
      
      // Criar link temporário para download
      const url = URL.createObjectURL(blob)
      const link = document.createElement('a')
      link.href = url
      link.download = fileName
      document.body.appendChild(link)
      link.click()
      
      // Limpar
      document.body.removeChild(link)
      URL.revokeObjectURL(url)
    }
    
    // Método específico para salvar itens filtrados por preço
    const saveFilteredByPrice = () => {
      saveFilteredItemsToFile(filteredItems.value)
    }
    
    // Método específico para salvar itens eletrônicos
    const saveElectronicsItems = () => {
      saveFilteredItemsToFile(electronicsItems.value)
    }
    
    return {
      items,
      filteredItems,
      electronicsItems,
      saveFilteredByPrice,
      saveElectronicsItems
    }
  }
}