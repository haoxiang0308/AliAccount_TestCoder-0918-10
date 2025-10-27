# 编译目标
build:
	@echo "编译项目..."
	gcc -o myprogram main.c

# 清理目标
clean:
	@echo "清理编译产物..."
	rm -f myprogram *.o

# 默认目标
all: build

# 帮助信息
help:
	@echo "可用目标:"
	@echo "  build - 编译项目"
	@echo "  clean - 清理编译产物"
	@echo "  all   - 编译项目 (默认)"
	@echo "  help  - 显示此帮助信息"