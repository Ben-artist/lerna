# @tsk/hooks

React Hooks 工具包，提供常用的自定义 React Hooks。

## 📦 安装

```bash
pnpm add @tsk/hooks
# 或
npm install @tsk/hooks
# 或
yarn add @tsk/hooks
```

## 🚀 使用方法

### 基本使用

```javascript
const { useCalculator } = require('@tsk/hooks');

function MyComponent() {
  const calculator = useCalculator();
  
  const result = calculator.add(5, 3); // 使用 tsk-utils 的 add 方法
  console.log(result); // 输出: 8
  
  return <div>计算结果: {result}</div>;
}
```

### 在 React 中使用

```javascript
import React from 'react';
import { useCalculator } from '@tsk/hooks';

function Calculator() {
  const calculator = useCalculator();
  const [a, setA] = useState(0);
  const [b, setB] = useState(0);
  const [result, setResult] = useState(0);
  
  const handleCalculate = () => {
    setResult(calculator.add(a, b));
  };
  
  return (
    <div>
      <input value={a} onChange={(e) => setA(Number(e.target.value))} />
      <span> + </span>
      <input value={b} onChange={(e) => setB(Number(e.target.value))} />
      <button onClick={handleCalculate}>=</button>
      <span>{result}</span>
    </div>
  );
}
```

## 📚 API 文档

### Hooks 列表

#### useCalculator

计算器 Hook，集成了 `@tsk/utils` 的 `add` 方法和其他基本运算。

**返回值**:
- `add(a, b)` - 加法运算（使用 tsk-utils 的 add 方法）
- `subtract(a, b)` - 减法运算
- `multiply(a, b)` - 乘法运算
- `divide(a, b)` - 除法运算

**示例**:
```javascript
const calculator = useCalculator();
const sum = calculator.add(5, 3); // 8
const diff = calculator.subtract(10, 4); // 6
```

#### 其他可添加的 Hooks

- `useLocalStorage` - 本地存储 Hook
- `useDebounce` - 防抖 Hook
- `useThrottle` - 节流 Hook
- `useAsync` - 异步操作 Hook
- `useToggle` - 布尔值切换 Hook

## 🛠️ 开发

```bash
# 进入包目录
cd packages/tsk-hooks

# 安装依赖
pnpm install

# 开发模式
pnpm run dev

# 构建
pnpm run build
```

## 📝 添加新的 Hook

1. 在 `index.js` 中导出新的 hook
2. 编写 hook 的实现
3. 添加相应的测试
4. 更新文档

示例：

```javascript
// useToggle.js
import { useState, useCallback } from 'react';

export function useToggle(initialValue = false) {
  const [value, setValue] = useState(initialValue);
  
  const toggle = useCallback(() => {
    setValue(v => !v);
  }, []);
  
  const setTrue = useCallback(() => setValue(true), []);
  const setFalse = useCallback(() => setValue(false), []);
  
  return [value, { toggle, setTrue, setFalse }];
}
```

## 📄 许可证

ISC
