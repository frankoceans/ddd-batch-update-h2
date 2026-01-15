# DDD批量更新系统 - H2内存数据库版本

## 🎯 项目简介

这是一个基于DDD (Domain Driven Design) 架构的批量更新系统，支持使用H2内存数据库进行开发和测试。

## ✨ 特性

- ✅ **H2内存数据库支持** - 无需MySQL即可运行
- ✅ **MySQL兼容模式** - 支持MySQL语法
- ✅ **DDD架构** - 领域驱动设计
- ✅ **批量更新** - 高效的批量数据处理
- ✅ **事务管理** - 保证数据一致性
- ✅ **事件驱动** - 基于领域事件的异步处理

## 🚀 快速开始

### 前置条件
- Java 8+
- Maven 3.6+

### 启动命令

```bash
# 编译项目
mvn clean compile

# 启动应用 (使用8081端口，推荐)
mvn spring-boot:run -Dspring-boot.run.profiles=h2-test

# 或使用8080端口
mvn spring-boot:run -Dspring-boot.run.profiles=h2
```

### 访问信息

- **应用地址**: http://localhost:8081
- **H2控制台**: http://localhost:8081/h2-console
- **JDBC URL**: `jdbc:h2:mem:ddd_batch_update`
- **用户名**: `sa`
- **密码**: `password`

## 📚 文档

- `QUICK_START_H2.md` - 快速使用指南
- `H2_SETUP_GUIDE.md` - 详细配置指南
- `H2_CONFIG_COMPLETE.md` - 配置完成总结

## 🔧 脚本

- `start-h2.sh` - Linux/Mac启动脚本
- `start-h2.bat` - Windows启动脚本
- `verify-h2.sh` - 配置验证脚本

## 📝 配置说明

### H2 vs MySQL

- **H2配置**: `application-h2.yml` (8080端口)
- **测试配置**: `application-h2-test.yml` (8081端口)
- **MySQL配置**: `application.yml` (生产环境)

### 依赖管理

项目同时支持MySQL和H2数据库，通过Spring Profiles切换：

- `h2`: 使用H2内存数据库 (8080端口)
- `h2-test`: 使用H2内存数据库 (8081端口)
- `mysql`: 使用MySQL数据库 (默认)

## ⚠️ 注意事项

- **数据持久性**: H2内存数据库重启后数据丢失
- **适用场景**: 开发和测试环境
- **生产环境**: 建议使用MySQL等持久化数据库

## 🏗️ 技术栈

- **Spring Boot** 2.7.18
- **H2 Database** 2.1.214
- **Spring Data JPA**
- **Maven**
- **Java 8+**

## 📄 许可证

MIT License

## 🤝 贡献

欢迎提交Pull Request和Issue！

---

**版本**: H2版本 v1.0.0  
**更新时间**: 2026-01-15