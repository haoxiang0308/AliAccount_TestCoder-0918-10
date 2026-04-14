# 生成随机文件名
set.seed(Sys.time())
random_name <- paste0(sample(c(letters, LETTERS, 0:9), 8, replace = TRUE), collapse = "")
output_file <- paste0(random_name, ".r")

# 创建示例数据
categories <- c("类别A", "类别B", "类别C", "类别D", "类别E")
values <- c(23, 45, 56, 78, 32)

# 创建数据框
data <- data.frame(
  category = categories,
  value = values
)

# 使用基础绘图系统绘制柱状图
png(filename = paste0(random_name, "_barplot.png"), width = 800, height = 600)

barplot(
  data$value,
  names.arg = data$category,
  main = "柱状图示例",
  xlab = "类别",
  ylab = "数值",
  col = rainbow(length(data$category)),
  border = "black",
  las = 1
)

# 添加数值标签
text(
  x = seq(1.2, by = 1.2, length.out = length(data$value)),
  y = data$value,
  labels = data$value,
  pos = 3,
  cex = 0.8
)

dev.off()

# 输出信息
cat("柱状图已绘制完成！\n")
cat("R脚本文件:", output_file, "\n")
cat("图片文件:", paste0(random_name, "_barplot.png"), "\n")

# 将当前脚本保存为随机命名的.r文件
writeLines(readLines(sys.nframe()), output_file)
