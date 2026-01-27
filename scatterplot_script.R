# Создаем случайное имя для файла
set.seed(42) # Для воспроизводимости, можно убрать
random_name <- paste0("scatterplot_", sample(1000:9999, 1), ".png")

# Генерируем случайные данные
x <- rnorm(100)
y <- rnorm(100)

# Строим диаграмму рассеяния
png(filename = random_name, width = 800, height = 600)
plot(x, y, 
     main = "Диаграмма рассеяния",
     xlab = "X",
     ylab = "Y",
     pch = 19,
     col = "blue")
dev.off()

cat("Диаграмма рассеяния сохранена в файл:", random_name, "\n")