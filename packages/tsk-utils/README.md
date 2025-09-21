# @tsk/utils

通用工具函数包，提供常用的 JavaScript 工具函数。

## 📦 安装

```bash
pnpm add @tsk/utils
# 或
npm install @tsk/utils
# 或
yarn add @tsk/utils
```

## 🚀 使用方法

```javascript
import { formatDate, debounce } from '@tsk/utils';

// 格式化日期
const formatted = formatDate(new Date(), 'YYYY-MM-DD');

// 防抖函数
const debouncedFn = debounce(() => {
  console.log('执行防抖函数');
}, 300);
```

## 📚 API 文档

### 工具函数列表

目前包中还没有具体的工具函数实现，你可以根据需要添加：

#### 日期工具
- `formatDate` - 格式化日期
- `parseDate` - 解析日期字符串
- `getDateRange` - 获取日期范围
- `isValidDate` - 验证日期有效性

#### 字符串工具
- `capitalize` - 首字母大写
- `camelCase` - 转换为驼峰命名
- `kebabCase` - 转换为短横线命名
- `snakeCase` - 转换为下划线命名

#### 数组工具
- `unique` - 数组去重
- `chunk` - 数组分块
- `flatten` - 数组扁平化
- `groupBy` - 数组分组

#### 对象工具
- `deepClone` - 深拷贝
- `deepMerge` - 深合并
- `pick` - 选择对象属性
- `omit` - 忽略对象属性

#### 函数工具
- `debounce` - 防抖
- `throttle` - 节流
- `memoize` - 记忆化
- `retry` - 重试机制

#### 验证工具
- `isEmail` - 邮箱验证
- `isPhone` - 手机号验证
- `isUrl` - URL验证
- `isIdCard` - 身份证验证

## 🛠️ 开发

```bash
# 进入包目录
cd packages/tsk-utils

# 安装依赖
pnpm install

# 开发模式
pnpm run dev

# 构建
pnpm run build
```

## 📝 添加新的工具函数

1. 在 `index.js` 中导出新的函数
2. 编写函数的实现
3. 添加相应的测试
4. 更新文档

示例：

```javascript
// debounce.js
export function debounce(func, wait, immediate = false) {
  let timeout;
  
  return function executedFunction(...args) {
    const later = () => {
      timeout = null;
      if (!immediate) func(...args);
    };
    
    const callNow = immediate && !timeout;
    
    clearTimeout(timeout);
    timeout = setTimeout(later, wait);
    
    if (callNow) func(...args);
  };
}
```

## 🧪 测试

```bash
# 运行测试
pnpm test

# 运行测试并生成覆盖率报告
pnpm test:coverage
```

## 📄 许可证

ISC
