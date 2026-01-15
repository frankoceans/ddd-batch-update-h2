@echo off
echo 🚀 DDD批量更新系统 - H2内存数据库模式
echo ==============================================
echo.

REM 检查Java
java -version >nul 2>&1
if errorlevel 1 (
    echo ❌ Java未安装或未配置PATH
    pause
    exit /b 1
)

REM 检查Maven
mvn -version >nul 2>&1
if errorlevel 1 (
    echo ❌ Maven未安装或未配置PATH
    pause
    exit /b 1
)

echo ✅ 环境检查通过
echo.

echo 选择启动模式:
echo 1. 8081端口启动 (推荐，避免端口冲突)
echo 2. 8080端口启动 (如8080端口可用)
echo 3. 仅编译项目
echo 4. 退出
echo.
set /p choice="请选择 (1-4): "

if "%choice%"=="1" (
    echo.
    echo 🔨 编译项目...
    mvn clean compile -q
    if errorlevel 1 (
        echo ❌ 编译失败
        pause
        exit /b 1
    )
    echo ✅ 编译成功
    echo.
    echo 🚀 启动应用 (8081端口)...
    echo 配置文件: application-h2-test.yml
    echo 应用地址: http://localhost:8081
    echo H2控制台: http://localhost:8081/h2-console
    echo JDBC URL: jdbc:h2:mem:ddd_batch_update
    echo 用户名: sa
    echo 密码: password
    echo.
    echo 按 Ctrl+C 停止应用
    echo =========================================
    mvn spring-boot:run -Dspring-boot.run.profiles=h2-test
) else if "%choice%"=="2" (
    echo.
    echo 🔨 编译项目...
    mvn clean compile -q
    if errorlevel 1 (
        echo ❌ 编译失败
        pause
        exit /b 1
    )
    echo ✅ 编译成功
    echo.
    echo 🚀 启动应用 (8080端口)...
    echo 配置文件: application-h2.yml
    echo 应用地址: http://localhost:8080
    echo H2控制台: http://localhost:8080/h2-console
    echo JDBC URL: jdbc:h2:mem:ddd_batch_update
    echo 用户名: sa
    echo 密码: password
    echo.
    echo 按 Ctrl+C 停止应用
    echo =========================================
    mvn spring-boot:run -Dspring-boot.run.profiles=h2
) else if "%choice%"=="3" (
    echo.
    echo 🔨 编译项目...
    mvn clean compile
    echo.
    echo ✅ 编译完成
    pause
) else if "%choice%"=="4" (
    echo 👋 再见！
    exit /b 0
) else (
    echo ❌ 无效选择
    pause
)

pause