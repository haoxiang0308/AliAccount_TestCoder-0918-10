# 编译目标
build:
	@echo "编译项目..."
	# 在这里添加您的编译命令
	# 例如: gcc -o myprogram main.c

# 清理目标
clean:
	@echo "清理项目..."
	# 在这里添加清理命令
	# 例如: rm -f myprogram *.o

# 重新编译（清理后重新编译）
rebuild: clean build

# 帮助信息
help:
	@echo "可用目标:"
	@echo "  build   - 编译项目"
	@echo "  clean   - 清理编译产物"
	@echo "  rebuild - 重新编译项目"
	@echo "  help    - 显示此帮助信息"