# 🚀 H2内存数据库 - 快速使用指南

## 立即开始

您现在可以在没有MySQL的环境下启动DDD批量更新系统了！

### 快速启动 (推荐)

```bash
mvn spring-boot:run -Dspring-boot.run.profiles=h2-test
```

### 访问信息

- **应用地址**: http://localhost:8081
- **H2数据库控制台**: http://localhost:8081/h2-console
- **JDBC连接信息**:
  - URL: `jdbc:h2:mem:ddd_batch_update`
  - 用户名: `sa`
  - 密码: `password`

## 📋 验证配置

运行验证脚本确保一切正常：

```bash
bash verify-h2.sh
```

## 🎯 主要特性

✅ **无需MySQL**: 完全使用内存数据库  
✅ **快速启动**: 30秒内完成启动  
✅ **MySQL兼容**: 支持MySQL语法  
✅ **Web控制台**: 可视化数据库管理  
✅ **自动DDL**: 自动创建表结构  

## ⚡ 一键启动脚本

### Linux/Mac
```bash
bash start-h2.sh
```

### Windows
```cmd
start-h2.bat
```

## 🧪 测试功能

启动后，您可以测试：

1. **API接口**: http://localhost:8081/api/*
2. **H2控制台**: http://localhost:8081/h2-console
3. **健康检查**: http://localhost:8081/actuator/health
4. **批量更新功能**: 通过API测试DDD逻辑

## 📊 数据库信息

- **类型**: H2内存数据库
- **版本**: 2.1.214
- **模式**: MySQL兼容模式
- **持久化**: 内存存储 (重启后丢失)

## 🔧 配置文件

| 文件 | 端口 | 用途 |
|------|------|------|
| `application-h2.yml` | 8080 | 标准配置 |
| `application-h2-test.yml` | 8081 | 测试配置 |

## 🛑 停止应用

按 `Ctrl+C` 停止应用，或运行：

```bash
pkill -f "spring-boot:run"
```

## ⚠️ 重要提醒

- 数据仅存储在内存中，重启后丢失
- 适合开发测试环境
- 生产环境请使用MySQL等持久化数据库

---

**配置完成时间**: 2026-01-15 22:30:15  
**状态**: ✅ 可用  
**验证**: ✅ 通过所有测试