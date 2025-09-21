# 开发指南

## 🏗️ 项目架构

这是一个基于 Lerna 的 monorepo 项目，采用以下架构：

- **包管理**: 使用 pnpm 作为包管理器
- **版本控制**: 使用 Lerna 进行版本管理和发布
- **包结构**: 所有包都放在 `packages/` 目录下
- **命名规范**: 所有包都使用 `@tsk/` 前缀

## 📁 目录结构说明

```
lerna/
├── packages/              # 子包目录
│   ├── tsk-hooks/        # React Hooks 包
│   │   ├── index.js      # 入口文件
│   │   ├── package.json  # 包配置
│   │   └── README.md     # 包文档
│   └── tsk-utils/        # 工具函数包
│       ├── index.js      # 入口文件
│       ├── package.json  # 包配置
│       └── README.md     # 包文档
├── lerna.json            # Lerna 配置
├── package.json          # 根项目配置
├── README.md             # 项目文档
└── DEVELOPMENT.md        # 开发指南（本文件）
```

## 🚀 开发流程

### 1. 环境准备

```bash
# 确保安装了 Node.js 16+ 和 pnpm
node --version  # 应该 >= 16.0.0
pnpm --version  # 应该 >= 8.0.0

# 安装所有依赖
pnpm install
```

### 2. 开发新功能

#### 添加新的工具函数到 @tsk/utils

```bash
# 1. 进入 utils 包目录
cd packages/tsk-utils

# 2. 编辑 index.js 添加新函数
# 例如添加一个格式化日期的函数

# 3. 测试函数
node index.js

# 4. 更新包的 README.md 文档
```

#### 添加新的 Hook 到 @tsk/hooks

```bash
# 1. 进入 hooks 包目录
cd packages/tsk-hooks

# 2. 编辑 index.js 添加新 Hook
# 例如添加一个 useLocalStorage Hook

# 3. 测试 Hook
node index.js

# 4. 更新包的 README.md 文档
```

### 3. 包间依赖

如果需要在包之间建立依赖关系：

```bash
# 例如：让 @tsk/hooks 依赖 @tsk/utils
npx lerna add @tsk/utils --scope=@tsk/hooks
```

### 4. 测试和构建

```bash
# 运行所有包的测试
pnpm test

# 构建所有包
pnpm build

# 运行所有包的开发脚本
pnpm dev
```

### 5. 版本管理和发布

```bash
# 查看哪些包有变更
pnpm changed

# 更新版本号（会提示选择版本类型）
pnpm version

# 发布包到 npm（需要先登录）
pnpm publish
```

## 📝 代码规范

### 命名规范

- **包名**: 使用 `@tsk/` 前缀，如 `@tsk/hooks`、`@tsk/utils`
- **函数名**: 使用驼峰命名，如 `formatDate`、`useLocalStorage`
- **文件名**: 使用短横线命名，如 `use-local-storage.js`

### 代码结构

```javascript
// 工具函数示例
export function formatDate(date, format = 'YYYY-MM-DD') {
  // 实现逻辑
  return formattedDate;
}

// Hook 示例
export function useLocalStorage(key, defaultValue) {
  // 实现逻辑
  return [value, setValue];
}
```

### 文档规范

- 每个包都要有独立的 README.md
- 函数要有 JSDoc 注释
- 提供使用示例
- 说明参数和返回值

## 🔧 常用命令速查

```bash
# 包管理
npx lerna list                    # 列出所有包
npx lerna add <pkg> --scope=<scope>  # 添加依赖
npx lerna clean                   # 清理所有包的 node_modules

# 脚本执行
npx lerna run <script>            # 运行所有包的脚本
npx lerna run <script> --scope=<scope>  # 运行特定包的脚本

# 版本和发布
npx lerna version                 # 更新版本
npx lerna publish                # 发布包
npx lerna changed                # 查看变更的包

# 开发
pnpm dev                         # 运行所有包的开发脚本
pnpm build                       # 构建所有包
pnpm test                        # 运行所有包的测试
```

## 🐛 常见问题

### Q: 如何添加新的包？

```bash
npx lerna create <package-name>
```

### Q: 如何删除包？

```bash
# 1. 删除包目录
rm -rf packages/<package-name>

# 2. 清理依赖
npx lerna clean
```

### Q: 如何更新所有包的依赖？

```bash
npx lerna update
```

### Q: 如何查看包的依赖关系？

```bash
npx lerna list --graph
```

## 📚 学习资源

- [Lerna 官方文档](https://lerna.js.org/)
- [pnpm 官方文档](https://pnpm.io/)
- [Monorepo 最佳实践](https://monorepo.tools/)
- [React Hooks 文档](https://reactjs.org/docs/hooks-intro.html)

## 🤝 贡献指南

1. Fork 项目
2. 创建功能分支
3. 编写代码和测试
4. 更新文档
5. 提交 Pull Request

---

**维护者**: TSK Team  
**最后更新**: 2024年12月
