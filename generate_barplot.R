# ============================================
# R语言柱状图绘制脚本
# 功能：绘制柱状图并保存到随机命名的.r文件
# ============================================

# 生成随机文件名（8位随机字符）
set.seed(as.integer(Sys.time()))
random_chars <- sample(c(letters, LETTERS, 0:9), 8, replace = TRUE)
random_name <- paste0(random_chars, collapse = "")
output_r_file <- paste0(random_name, ".r")
output_png_file <- paste0(random_name, "_barplot.png")

# 创建示例数据
categories <- c("类别A", "类别B", "类别C", "类别D", "类别E")
values <- c(23, 45, 56, 78, 32)

# 创建数据框
data <- data.frame(
  category = categories,
  value = values
)

# 打印数据信息
cat("=== 数据信息 ===\n")
print(data)
cat("\n")

# 使用基础绘图系统绘制柱状图并保存为PNG
cat("正在生成柱状图...\n")
png(filename = output_png_file, width = 800, height = 600, res = 100)

# 绘制柱状图
bar_positions <- barplot(
  data$value,
  names.arg = data$category,
  main = "柱状图示例",
  xlab = "类别",
  ylab = "数值",
  col = rainbow(length(data$category)),
  border = "black",
  las = 1,
  ylim = c(0, max(data$value) * 1.2)  # 为标签留出空间
)

# 添加数值标签
text(
  x = bar_positions,
  y = data$value,
  labels = data$value,
  pos = 3,
  cex = 1.0,
  col = "darkblue",
  font = 2
)

# 关闭图形设备
dev.off()

# 输出结果信息
cat("\n=== 完成 ===\n")
cat("柱状图已成功绘制！\n")
cat("R脚本文件:", output_r_file, "\n")
cat("图片文件:", output_png_file, "\n")

# 将当前脚本内容保存为随机命名的.r文件
script_content <- readLines(sys.nframe())
writeLines(script_content, output_r_file)
cat("脚本已保存为:", output_r_file, "\n")
