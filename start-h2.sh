#!/bin/bash

# H2数据库启动脚本 - 使用内存数据库替代MySQL

echo "🚀 DDD批量更新系统 - H2内存数据库模式"
echo "======================================"
echo ""

# 检查基本环境
check_env() {
    echo "🔍 检查环境..."
    
    # 检查Java
    if ! command -v java > /dev/null 2>&1; then
        echo "❌ Java未安装"
        return 1
    fi
    
    # 检查Maven
    if ! command -v mvn > /dev/null 2>&1; then
        echo "❌ Maven未安装"
        return 1
    fi
    
    echo "✅ 环境检查通过"
    return 0
}

# 编译并下载依赖
compile_and_build() {
    echo "🔨 编译并构建项目..."
    echo "正在下载依赖 (包括H2数据库)..."
    if mvn clean compile -q; then
        echo "✅ 编译成功"
        return 0
    else
        echo "❌ 编译失败"
        return 1
    fi
}

# 启动应用 (前台)
start_app_foreground() {
    echo "🚀 启动应用 (前台模式)..."
    echo "配置文件: application-h2.yml"
    echo "端口: 8080"
    echo "H2控制台: http://localhost:8080/h2-console"
    echo "按 Ctrl+C 停止"
    echo "=========================================="
    
    # 使用H2配置文件启动
    mvn spring-boot:run -Dspring-boot.run.profiles=h2
}

# 启动应用 (后台)
start_app_background() {
    echo "🚀 启动应用 (后台模式)..."
    echo "配置文件: application-h2.yml"
    
    # 使用H2配置文件后台启动
    nohup mvn spring-boot:run -Dspring-boot.run.profiles=h2 > h2-app.log 2>&1 &
    pid=$!
    echo "应用已后台启动，PID: $pid"
    echo "日志文件: h2-app.log"
    echo "查看日志: tail -f h2-app.log"
    echo "停止应用: kill $pid"
    
    # 等待并检查启动状态
    echo "等待应用启动..."
    sleep 15
    if ps -p $pid > /dev/null 2>&1; then
        echo "✅ 应用启动成功"
        echo "访问地址: http://localhost:8080"
        echo "H2控制台: http://localhost:8080/h2-console"
        echo "JDBC URL: jdbc:h2:mem:ddd_batch_update"
        echo "用户名: sa"
        echo "密码: password"
    else
        echo "❌ 应用启动失败"
        echo "查看日志: cat h2-app.log"
    fi
}

# 检查应用状态
check_app_status() {
    echo "🔍 检查应用状态..."
    
    # 检查端口8080是否被占用
    if lsof -Pi :8080 -sTCP:LISTEN -t >/dev/null 2>&1; then
        echo "✅ 应用正在运行 (端口8080)"
        echo "访问地址: http://localhost:8080"
        echo "H2控制台: http://localhost:8080/h2-console"
    else
        echo "❌ 应用未运行"
    fi
}

# 停止应用
stop_app() {
    echo "🛑 停止应用..."
    
    # 查找并停止Spring Boot进程
    pkill -f "spring-boot:run" 2>/dev/null
    pkill -f "ddd-batch-update" 2>/dev/null
    
    echo "✅ 应用已停止"
}

# 显示菜单
show_menu() {
    echo "请选择操作:"
    echo "1. 前台启动 (推荐)"
    echo "2. 后台启动"
    echo "3. 检查运行状态"
    echo "4. 停止应用"
    echo "5. 重新编译"
    echo "6. 退出"
    echo ""
    read -p "请选择 (1-6): " choice
}

# 主流程
main() {
    if ! check_env; then
        exit 1
    fi
    
    while true; do
        show_menu
        case $choice in
            1)
                compile_and_build
                start_app_foreground
                ;;
            2)
                compile_and_build
                start_app_background
                ;;
            3)
                check_app_status
                ;;
            4)
                stop_app
                ;;
            5)
                compile_and_build
                ;;
            6)
                echo "👋 再见！"
                exit 0
                ;;
            *)
                echo "❌ 无效选择"
                ;;
        esac
        echo ""
        read -p "按回车继续..."
        clear
    done
}

# 命令行模式
if [[ "$1" == "--fg" ]] || [[ "$1" == "--foreground" ]]; then
    check_env && compile_and_build && start_app_foreground
elif [[ "$1" == "--bg" ]] || [[ "$1" == "--background" ]]; then
    check_env && compile_and_build && start_app_background
elif [[ "$1" == "--status" ]]; then
    check_app_status
elif [[ "$1" == "--stop" ]]; then
    stop_app
elif [[ "$1" == "--compile" ]]; then
    check_env && compile_and_build
else
    main
fi