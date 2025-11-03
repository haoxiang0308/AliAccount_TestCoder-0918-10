// Example demonstrating Vue-like computed property for filtering a list
// This implementation simulates the reactive behavior without requiring Vue

// Simple reactive system to simulate Vue's reactivity
class ReactiveValue {
  constructor(value) {
    this._value = value;
    this._watchers = [];
  }

  get value() {
    return this._value;
  }

  set value(newValue) {
    this._value = newValue;
    this._watchers.forEach(watcher => watcher());
  }

  watch(callback) {
    this._watchers.push(callback);
  }
}

// Function to create a computed property
function computed(getter) {
  // Always recalculate when accessed to ensure reactivity
  return {
    get value() {
      return getter();
    }
  };
}

// Example data
const items = new ReactiveValue([
  { id: 1, name: 'Apple', type: 'fruit' },
  { id: 2, name: 'Banana', type: 'fruit' },
  { id: 3, name: 'Carrot', type: 'vegetable' },
  { id: 4, name: 'Broccoli', type: 'vegetable' },
  { id: 5, name: 'Orange', type: 'fruit' }
]);

// Reactive filter term
const filterTerm = new ReactiveValue('');

// Computed property that filters the list based on the filter term
const filteredItems = computed(() => {
  if (!filterTerm.value) {
    return items.value;
  }
  return items.value.filter(item => 
    item.name.toLowerCase().includes(filterTerm.value.toLowerCase()) ||
    item.type.toLowerCase().includes(filterTerm.value.toLowerCase())
  );
});

// Watch for changes to filterTerm to update the computed property
filterTerm.watch(() => {
  // In a real Vue implementation, this would be handled automatically
  // For our simulation, we just need to know that the computed value will be recalculated when accessed
});

// Function to generate a random filename
function generateRandomFilename(prefix = 'filtered_data', extension = 'json') {
  const randomString = Math.random().toString(36).substring(2, 15);
  const timestamp = Date.now();
  return `${prefix}_${randomString}_${timestamp}.${extension}`;
}

// Function to simulate saving the filtered data to a file
function saveFilteredDataToFile() {
  const fileName = generateRandomFilename();
  const dataToSave = JSON.stringify(filteredItems.value, null, 2);
  
  console.log(`Generated filename: ${fileName}`);
  console.log(`Data to save:`, filteredItems.value);
  
  // In a real environment, you would write to a file here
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

// Change filter again
filterTerm.value = 'broccoli';
console.log('Filtered items (with "broccoli" filter):', filteredItems.value);

const savedFile2 = saveFilteredDataToFile();
console.log('Saved to file:', savedFile2.fileName);