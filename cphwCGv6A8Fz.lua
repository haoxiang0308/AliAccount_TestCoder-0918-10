-- Define a table with methods using metatable
local MyTable = {}
MyTable.__index = MyTable  -- This allows the table to access its own methods

-- Constructor function to create new instances
function MyTable:new(value)
    local obj = {
        value = value or 0,
        items = {}
    }
    setmetatable(obj, self)
    return obj
end

-- Method to set a value
function MyTable:set_value(val)
    self.value = val
    print("Value set to: " .. val)
end

-- Method to get the value
function MyTable:get_value()
    return self.value
end

-- Method to add an item
function MyTable:add_item(item)
    table.insert(self.items, item)
    print("Added item: " .. tostring(item))
end

-- Method to get all items
function MyTable:get_items()
    return self.items
end

-- Method to get the count of items
function MyTable:item_count()
    return #self.items
end

-- Define metamethod for addition
function MyTable.__add(a, b)
    local result = MyTable:new()
    result.value = a.value + b.value
    for i = 1, #a.items do
        table.insert(result.items, a.items[i])
    end
    for i = 1, #b.items do
        table.insert(result.items, b.items[i])
    end
    return result
end

-- Define metamethod for string representation
function MyTable.__tostring(obj)
    return "MyTable object with value: " .. obj.value .. " and " .. obj.item_count(obj) .. " items"
end

-- Define metamethod for equality
function MyTable.__eq(a, b)
    return a.value == b.value and #a.items == #b.items
end

-- Example usage:
print("Creating two table instances...")

local obj1 = MyTable:new(10)
obj1:add_item("apple")
obj1:add_item("banana")

local obj2 = MyTable:new(5)
obj2:add_item("orange")

print("\nObject 1: " .. tostring(obj1))
print("Object 2: " .. tostring(obj2))

print("\nAdding objects together...")
local obj3 = obj1 + obj2
print("Result of addition: " .. tostring(obj3))

print("\nDemonstrating method calls:")
print("obj1 value: " .. obj1:get_value())
print("obj2 value: " .. obj2:get_value())

print("\nAre obj1 and obj2 equal? " .. (obj1 == obj2 and "Yes" or "No"))

return MyTable