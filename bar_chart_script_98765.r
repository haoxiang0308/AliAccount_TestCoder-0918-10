# R script to create a bar chart

# Sample data
departments <- c("Sales", "Marketing", "IT", "HR", "Finance")
employees <- c(45, 32, 28, 22, 18)

# Create bar chart
barplot(employees, 
        names.arg = departments,
        main = "Number of Employees by Department",
        xlab = "Department",
        ylab = "Number of Employees",
        col = "coral",
        border = "darkred")

# Optional: Save the plot to a file
# png("employee_chart.png")
# barplot(employees, 
#         names.arg = departments,
#         main = "Number of Employees by Department",
#         xlab = "Department",
#         ylab = "Number of Employees",
#         col = "coral",
#         border = "darkred")
# dev.off()