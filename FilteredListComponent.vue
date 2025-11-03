<template>
  <div>
    <h2>Filtered List Example</h2>
    <input v-model="searchTerm" placeholder="Filter items..." />
    <ul>
      <li v-for="item in filteredList" :key="item.id">{{ item.name }}</li>
    </ul>
  </div>
</template>

<script>
import { ref, computed } from 'vue'

export default {
  name: 'FilteredListComponent',
  setup() {
    const searchTerm = ref('')
    
    const originalList = ref([
      { id: 1, name: 'Apple' },
      { id: 2, name: 'Banana' },
      { id: 3, name: 'Cherry' },
      { id: 4, name: 'Date' },
      { id: 5, name: 'Elderberry' }
    ])
    
    // Computed property to filter the list based on search term
    const filteredList = computed(() => {
      if (!searchTerm.value) {
        return originalList.value
      }
      return originalList.value.filter(item => 
        item.name.toLowerCase().includes(searchTerm.value.toLowerCase())
      )
    })
    
    return {
      searchTerm,
      filteredList
    }
  }
}
</script>