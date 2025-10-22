# 编译目标
compile:
	@echo "开始编译..."
	# 这里可以添加实际的编译命令
	# 例如: gcc -o myprogram main.c

# 清理目标
clean:
	@echo "清理编译产物..."
	# 这里可以添加实际的清理命令
	# 例如: rm -f myprogram *.o

# 默认目标
all: compile

# 帮助信息
help:
	@echo "可用目标:"
	@echo "  compile - 编译项目"
	@echo "  clean   - 清理编译产物"
	@echo "  help    - 显示此帮助信息"
	@echo "  all     - 编译项目(默认)"