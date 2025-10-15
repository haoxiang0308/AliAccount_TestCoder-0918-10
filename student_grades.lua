-- Lua script to store student grades in a table and calculate average
local studentGrades = {
    {name = "Alice", grade = 85},
    {name = "Bob", grade = 92},
    {name = "Charlie", grade = 78},
    {name = "Diana", grade = 96},
    {name = "Eve", grade = 88}
}

-- Function to calculate average grade
function calculateAverage(grades)
    local sum = 0
    local count = 0
    
    for i, student in ipairs(grades) do
        sum = sum + student.grade
        count = count + 1
    end
    
    if count == 0 then
        return 0
    else
        return sum / count
    end
end

-- Calculate and print the average
local avg = calculateAverage(studentGrades)
print("Student Grades:")
for i, student in ipairs(studentGrades) do
    print(student.name .. ": " .. student.grade)
end

print("\nAverage Grade: " .. string.format("%.2f", avg))

-- Save the table and average to a file with random name
local randomName = "grades_output_" .. tostring(os.time()) .. "_" .. math.random(10000, 99999) .. ".lua"
local file = io.open(randomName, "w")

if file then
    file:write("-- Student grades data and average\n")
    file:write("local studentGrades = {\n")
    for i, student in ipairs(studentGrades) do
        file:write("    {name = \"" .. student.name .. "\", grade = " .. student.grade .. "},\n")
    end
    file:write("}\n\n")
    file:write("-- Average grade: " .. string.format("%.2f", avg) .. "\n")
    file:write("local average = " .. avg .. "\n")
    file:write("return {grades = studentGrades, average = average}\n")
    file:close()
    
    print("\nData saved to: " .. randomName)
else
    print("Error: Could not create file " .. randomName)
end