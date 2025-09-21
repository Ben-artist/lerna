# TSK Monorepo 项目

这是一个使用 Lerna 管理的 monorepo 项目，包含多个相关的 npm 包。

## 📁 项目结构

```
lerna/
├── packages/           # 子包目录
│   ├── tsk-hooks/     # React Hooks 工具包
│   └── tsk-utils/     # 通用工具函数包
├── lerna.json         # Lerna 配置文件
├── package.json       # 根项目配置
└── pnpm-lock.yaml     # pnpm 锁文件
```

## 🚀 快速开始

### 环境要求

- Node.js >= 16.0.0
- pnpm >= 8.0.0
- TypeScript >= 5.0.0

### 安装依赖

```bash
# 安装所有包的依赖
pnpm install

# 或者使用 lerna 命令
npx lerna bootstrap
```

### 开发模式

```bash
# 运行所有包的开发脚本（TypeScript）
npx lerna run dev

# 运行特定包的开发脚本
npx lerna run dev --scope=@tsk/hooks
npx lerna run dev --scope=@tsk/utils

# 构建所有包（编译 TypeScript）
npx lerna run build
```

## 📦 包说明

### @tsk/hooks

React Hooks 工具包，提供常用的自定义 React Hooks。

**位置**: `packages/tsk-hooks/`

**使用方法**:
```typescript
import { useCalculator, useLocalStorage } from '@tsk/hooks';

// 使用计算器 Hook
const calculator = useCalculator();
const result = calculator.add(5, 3); // TypeScript 类型安全

// 使用本地存储 Hook
const [value, setValue] = useLocalStorage<string>('key', 'default');
```

**开发**:
```bash
cd packages/tsk-hooks
pnpm run dev
```

### @tsk/utils

通用工具函数包，提供常用的 JavaScript 工具函数。

**位置**: `packages/tsk-utils/`

**使用方法**:
```typescript
import { add, subtract, createCalculator, Calculator } from '@tsk/utils';

// 直接使用工具函数
const result = add(5, 3); // TypeScript 类型安全

// 使用计算器接口
const calculator: Calculator = createCalculator();
const sum = calculator.add(10, 20);
```

**开发**:
```bash
cd packages/tsk-utils
pnpm run dev
```

## 🛠️ 常用命令

### Lerna 命令

```bash
# 查看所有包
npx lerna list

# 运行所有包的测试
npx lerna run test

# 构建所有包
npx lerna run build

# 发布包（需要先登录 npm）
npx lerna publish

# 添加依赖到特定包
npx lerna add <package-name> --scope=@tsk/hooks

# 添加依赖到所有包
npx lerna add <package-name>
```

### 包管理

```bash
# 创建新包
npx lerna create <package-name>

# 删除包
npx lerna clean

# 更新依赖
npx lerna update
```

## 🔧 开发指南

### 添加新功能

1. 确定功能属于哪个包（hooks 或 utils）
2. 在对应包的目录下开发
3. 更新包的 `package.json` 版本号
4. 测试功能是否正常工作
5. 提交代码并发布

### 包间依赖

如果 `@tsk/hooks` 需要使用 `@tsk/utils` 的功能：

```bash
npx lerna add @tsk/utils --scope=@tsk/hooks
```

### 版本管理

- 使用 `npx lerna version` 来统一管理所有包的版本
- 支持独立版本和固定版本两种模式
- 当前配置为独立版本模式

## 📝 注意事项

1. **包命名**: 所有包都使用 `@tsk/` 前缀
2. **包管理器**: 使用 pnpm 作为包管理器
3. **Node 版本**: 确保使用 Node.js 16+ 版本
4. **代码规范**: 建议使用 ESLint 和 Prettier 保持代码风格一致

## 🤝 贡献指南

1. Fork 项目
2. 创建功能分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 创建 Pull Request

## 📄 许可证

本项目使用 ISC 许可证 - 查看 [LICENSE](LICENSE) 文件了解详情。

## 🔗 相关链接

- [Lerna 官方文档](https://lerna.js.org/)
- [pnpm 官方文档](https://pnpm.io/)
- [Monorepo 最佳实践](https://monorepo.tools/)

---

**最后更新**: 2024年12月
**维护者**: TSK Team
