<template>
  <div class="filter-example">
    <h2>Vue 3 Computed Property Filter Example</h2>
    
    <div class="controls">
      <label for="filterInput">Filter items:</label>
      <input 
        id="filterInput"
        v-model="filterTerm" 
        placeholder="Enter filter term..." 
      />
    </div>
    
    <div class="results">
      <h3>Results ({{ filteredItems.length }} items):</h3>
      <ul>
        <li v-for="item in filteredItems" :key="item.id">
          {{ item.name }} ({{ item.type }})
        </li>
      </ul>
    </div>
    
    <div class="actions">
      <button @click="saveFilteredData">Save Filtered Data to File</button>
    </div>
  </div>
</template>

<script>
import { ref, computed } from 'vue'

export default {
  name: 'VueComputedFilterExample',
  setup() {
    // Reactive data
    const items = ref([
      { id: 1, name: 'Apple', type: 'fruit' },
      { id: 2, name: 'Banana', type: 'fruit' },
      { id: 3, name: 'Carrot', type: 'vegetable' },
      { id: 4, name: 'Broccoli', type: 'vegetable' },
      { id: 5, name: 'Orange', type: 'fruit' },
      { id: 6, name: 'Spinach', type: 'vegetable' }
    ])
    
    const filterTerm = ref('')
    
    // Computed property that filters the list based on the filter term
    const filteredItems = computed(() => {
      if (!filterTerm.value) {
        return items.value
      }
      return items.value.filter(item => 
        item.name.toLowerCase().includes(filterTerm.value.toLowerCase()) ||
        item.type.toLowerCase().includes(filterTerm.value.toLowerCase())
      )
    })
    
    // Function to generate a random filename
    function generateRandomFilename(prefix = 'filtered_data', extension = 'json') {
      const randomString = Math.random().toString(36).substring(2, 15)
      const timestamp = Date.now()
      return `${prefix}_${randomString}_${timestamp}.${extension}`
    }
    
    // Function to save filtered data to a file (for browser environment)
    function saveFilteredData() {
      const fileName = generateRandomFilename()
      const dataToSave = JSON.stringify(filteredItems.value, null, 2)
      
      // Create a Blob and download it
      const blob = new Blob([dataToSave], { type: 'application/json' })
      const url = URL.createObjectURL(blob)
      
      const link = document.createElement('a')
      link.href = url
      link.download = fileName
      document.body.appendChild(link)
      link.click()
      document.body.removeChild(link)
      URL.revokeObjectURL(url)
      
      console.log(`Filtered data saved to ${fileName}`)
    }
    
    return {
      filterTerm,
      filteredItems,
      saveFilteredData
    }
  }
}
</script>

<style scoped>
.filter-example {
  max-width: 600px;
  margin: 0 auto;
  padding: 20px;
  font-family: Arial, sans-serif;
}

.controls {
  margin-bottom: 20px;
}

.controls label {
  display: block;
  margin-bottom: 5px;
  font-weight: bold;
}

.controls input {
  width: 100%;
  padding: 8px;
  border: 1px solid #ccc;
  border-radius: 4px;
  box-sizing: border-box;
}

.results {
  margin-bottom: 20px;
}

.results h3 {
  margin-top: 0;
}

.results ul {
  list-style: none;
  padding: 0;
}

.results li {
  padding: 8px;
  border-bottom: 1px solid #eee;
}

.actions button {
  background-color: #4CAF50;
  color: white;
  padding: 10px 15px;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}

.actions button:hover {
  background-color: #45a049;
}
</style>