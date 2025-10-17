import React from 'react';
import useCounter from './useCounter';

// 使用自定义Hook的示例组件
const CounterExample = () => {
  // 使用useCounter Hook
  const { count, increment, decrement, reset, setValue } = useCounter(0);

  return (
    <div style={{ padding: '20px', textAlign: 'center' }}>
      <h2>计数器示例</h2>
      <p>当前计数: <strong>{count}</strong></p>
      
      <div style={{ margin: '10px 0' }}>
        <button onClick={increment} style={{ margin: '0 5px' }}>
          增加 (+)
        </button>
        <button onClick={decrement} style={{ margin: '0 5px' }}>
          减少 (-)
        </button>
        <button onClick={reset} style={{ margin: '0 5px' }}>
          重置
        </button>
      </div>
      
      <div style={{ margin: '10px 0' }}>
        <button onClick={() => setValue(10)} style={{ margin: '0 5px' }}>
          设置为 10
        </button>
        <button onClick={() => setValue(0)} style={{ margin: '0 5px' }}>
          设置为 0
        </button>
      </div>
    </div>
  );
};

export default CounterExample;