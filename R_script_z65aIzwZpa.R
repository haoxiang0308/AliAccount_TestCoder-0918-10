# Генерация случайных данных
set.seed(42)  # Для воспроизводимости
n <- 100
x <- rnorm(n)
y <- rnorm(n)

# Создание диаграммы рассеяния
plot(x, y, main="Диаграмма рассеяния", xlab="X", ylab="Y", pch=19, col="blue")

# Сохранение графика в файл PNG со случайным именем
png_filename <- paste0("scatter_plot_", sample(10000:99999, 1), ".png")
png(png_filename, width=800, height=600)
plot(x, y, main="Диаграмма рассеяния", xlab="X", ylab="Y", pch=19, col="blue")
dev.off()

cat("График сохранен в файл:", png_filename, "\n")