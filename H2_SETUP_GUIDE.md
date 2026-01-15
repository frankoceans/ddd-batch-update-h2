# H2内存数据库配置指南

## 概述

本指南将帮助您配置H2内存数据库替代MySQL，使DDD批量更新系统能够在没有MySQL数据库的环境下启动和测试。

## 配置完成状态

✅ **H2数据库依赖已添加到pom.xml**
✅ **H2配置文件已创建 (application-h2.yml)**  
✅ **测试端口配置文件已创建 (application-h2-test.yml)**
✅ **应用启动测试成功**

## 快速启动

### 方法1: 使用8081端口启动 (推荐)

```bash
mvn spring-boot:run -Dspring-boot.run.profiles=h2-test
```

### 方法2: 使用8080端口启动 (如端口可用)

```bash
mvn spring-boot:run -Dspring-boot.run.profiles=h2
```

### 方法3: 使用启动脚本

```bash
bash start-h2.sh
```

## 启动验证

启动成功后，您将看到以下日志信息：

```
The following 1 profile is active: "h2-test"
H2 console available at '/h2-console'. Database available at 'jdbc:h2:mem:ddd_batch_update'
Using dialect: org.hibernate.dialect.H2Dialect
Tomcat started on port(s): 8081 (http) with context path ''
DDD批量更新系统启动完成！
```

## H2控制台访问

启动后，您可以访问H2控制台进行数据库管理：

- **URL**: http://localhost:8081/h2-console
- **JDBC URL**: `jdbc:h2:mem:ddd_batch_update`
- **用户名**: `sa`
- **密码**: `password`

## 配置文件说明

### application-h2.yml (8080端口)
- 完整的H2配置
- 端口: 8080
- 适用于标准部署

### application-h2-test.yml (8081端口)  
- 测试用H2配置
- 端口: 8081
- 避免端口冲突

## 技术特性

### H2数据库特性
- **内存数据库**: 数据存储在内存中，应用重启后数据丢失
- **MySQL兼容模式**: 使用MySQL语法兼容模式
- **自动DDL**: 启动时自动创建表结构
- **控制台界面**: 提供Web界面管理数据库

### JPA配置
- **方言**: org.hibernate.dialect.H2Dialect
- **DDL模式**: create-drop (启动时创建，关闭时删除)
- **SQL显示**: 启用SQL日志输出
- **批处理**: 支持批量插入和更新

## 依赖说明

pom.xml中新增的H2依赖：

```xml
<!-- H2 Database (用于无MySQL环境测试) -->
<dependency>
    <groupId>com.h2database</groupId>
    <artifactId>h2</artifactId>
    <scope>runtime</scope>
</dependency>
```

## 已知限制

1. **数据持久性**: H2内存数据库在应用重启后会丢失所有数据
2. **并发限制**: 相比MySQL并发性能较低
3. **功能限制**: 某些MySQL特有功能可能不可用

## 生产环境建议

对于生产环境，建议：
1. 使用MySQL或其他关系型数据库
2. 配置数据持久化
3. 设置适当的连接池参数
4. 配置数据库备份策略

## 故障排除

### 端口占用
如果遇到端口占用错误：
- 使用8081端口配置 (h2-test)
- 或者修改配置文件使用其他端口

### 依赖下载失败
如果H2依赖下载失败：
- 检查网络连接
- 确认阿里云Maven镜像配置正确
- 手动清理Maven缓存: `mvn dependency:purge-local-repository`

### 启动失败
检查日志文件：
- 查看详细错误信息
- 确认Java版本兼容性 (Java 8+)
- 验证Maven配置正确性

## 测试功能

启动成功后，您可以测试以下功能：

1. **API接口测试**: 访问 http://localhost:8081
2. **数据库操作**: 通过H2控制台查看表结构
3. **批量更新功能**: 测试DDD批量更新核心逻辑
4. **事件系统**: 验证领域事件机制

---

**配置完成时间**: 2026-01-15 21:13:19  
**测试状态**: ✅ 启动成功  
**H2版本**: 2.1.214  
**Spring Boot版本**: 2.7.18