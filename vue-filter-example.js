// Vue 3 Composition API example with computed property for filtering
import { ref, computed } from 'vue'

// Example data
const items = ref([
  { id: 1, name: 'Apple', type: 'fruit' },
  { id: 2, name: 'Banana', type: 'fruit' },
  { id: 3, name: 'Carrot', type: 'vegetable' },
  { id: 4, name: 'Broccoli', type: 'vegetable' },
  { id: 5, name: 'Orange', type: 'fruit' }
])

// Reactive filter term
const filterTerm = ref('')

// Computed property that filters the list based on the filter term
const filteredItems = computed(() => {
  if (!filterTerm.value) {
    return items.value
  }
  return items.value.filter(item => 
    item.name.toLowerCase().includes(filterTerm.value.toLowerCase())
  )
})

// Function to generate a random filename
function generateRandomFilename(prefix = 'filtered_data', extension = 'json') {
  const randomString = Math.random().toString(36).substring(2, 15);
  const timestamp = Date.now();
  return `${prefix}_${randomString}_${timestamp}.${extension}`;
}

// Example of how to save the filtered data (in Node.js environment)
// For browser environments, you'd use the Blob approach shown in the previous file
function saveFilteredDataToFile() {
  const fileName = generateRandomFilename();
  const dataToSave = JSON.stringify(filteredItems.value, null, 2);
  
  console.log(`Generated filename: ${fileName}`);
  console.log(`Data to save:`, filteredItems.value);
  
  // In a Node.js environment, you would use:
  // const fs = require('fs');
  // fs.writeFileSync(fileName, dataToSave);
  
  return { fileName, dataToSave };
}

// Example usage:
console.log('All items:', items.value);
console.log('Filtered items (no filter):', filteredItems.value);

filterTerm.value = 'fruit'; // Apply filter
console.log('Filtered items (with "fruit" filter):', filteredItems.value);

const savedFile = saveFilteredDataToFile();
console.log('Saved to file:', savedFile.fileName);

export { filteredItems, filterTerm, saveFilteredDataToFile, generateRandomFilename }