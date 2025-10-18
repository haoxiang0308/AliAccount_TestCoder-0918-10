# Создание случайных данных для диаграммы рассеяния
set.seed(123)  # Для воспроизводимости результатов
x <- rnorm(100)
y <- 2 * x + rnorm(100, sd = 0.5)

# Создание диаграммы рассеяния
plot(x, y, 
     main = "Диаграмма рассеяния", 
     xlab = "X переменная", 
     ylab = "Y переменная",
     pch = 19,  # Тип точки (заполненный кружок)
     col = "blue"  # Цвет точек
)

# Добавление линии тренда
abline(lm(y ~ x), col = "red", lwd = 2)

# Сохранение графика в файл
png(filename = "scatter_plot_output.png", width = 800, height = 600)
plot(x, y, 
     main = "Диаграмма рассеяния", 
     xlab = "X переменная", 
     ylab = "Y переменная",
     pch = 19, 
     col = "blue"
)
abline(lm(y ~ x), col = "red", lwd = 2)
dev.off()

cat("График сохранен в файл scatter_plot_output.png\\n")
