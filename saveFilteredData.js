// Utility function to save filtered data to a file with random name
import { ref, computed } from 'vue'

// Function to generate a random filename
function generateRandomFilename(extension = 'json') {
  const randomString = Math.random().toString(36).substring(2, 15) + Math.random().toString(36).substring(2, 15);
  const timestamp = Date.now();
  return `${randomString}_${timestamp}.${extension}`;
}

// Function to save data to a file (simulated for browser environment)
function saveToFile(data, filename) {
  // In a real Vue application with Node.js backend, you would use fs module
  // For browser environment, we'll simulate the file creation
  const blob = new Blob([JSON.stringify(data, null, 2)], { type: 'application/json' });
  const url = URL.createObjectURL(blob);
  
  // Create a temporary link to trigger download
  const link = document.createElement('a');
  link.href = url;
  link.download = filename;
  document.body.appendChild(link);
  link.click();
  document.body.removeChild(link);
  URL.revokeObjectURL(url);
}

// Example Vue component with computed property and save functionality
export default {
  name: 'SaveFilteredListComponent',
  setup() {
    const searchTerm = ref('')
    
    const originalList = ref([
      { id: 1, name: 'Apple', category: 'fruit' },
      { id: 2, name: 'Banana', category: 'fruit' },
      { id: 3, name: 'Carrot', category: 'vegetable' },
      { id: 4, name: 'Broccoli', category: 'vegetable' },
      { id: 5, name: 'Orange', category: 'fruit' }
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
    
    // Method to save filtered list to a file with random name
    const saveFilteredList = () => {
      const randomFilename = generateRandomFilename('json')
      saveToFile(filteredList.value, randomFilename)
      console.log(`Filtered list saved to ${randomFilename}`)
    }
    
    return {
      searchTerm,
      filteredList,
      saveFilteredList
    }
  }
}