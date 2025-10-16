# Создание случайных данных
set.seed(123)  # Для воспроизводимости
x <- rnorm(100)
y <- rnorm(100)

# Создание диаграммы рассеяния
plot(x, y, 
     main = "Диаграмма рассеяния", 
     xlab = "X", 
     ylab = "Y",
     pch = 19,  # Сплошные точки
     col = "blue")

# Генерация случайного имени файла
random_name <- paste0("scatter_plot_", sample(1000:9999, 1), ".png")

# Сохранение диаграммы в файл
png(random_name, width = 800, height = 600)
plot(x, y, 
     main = "Диаграмма рассеяния", 
     xlab = "X", 
     ylab = "Y",
     pch = 19, 
     col = "blue")
dev.off()

cat("Диаграмма рассеяния сохранена в файл:", random_name, "\n")