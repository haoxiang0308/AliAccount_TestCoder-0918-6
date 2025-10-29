def factorial(n):
    """
    计算给定数字的阶乘
    
    参数:
    n (int): 非负整数
    
    返回:
    int: n的阶乘值
    
    异常:
    ValueError: 当n为负数时抛出异常
    """
    if n < 0:
        raise ValueError("阶乘不能计算负数")
    
    if n == 0 or n == 1:
        return 1
    
    result = 1
    for i in range(2, n + 1):
        result *= i
    
    return result


# 测试函数
if __name__ == "__main__":
    # 测试一些阶乘值
    test_values = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
    
    print("阶乘计算结果:")
    for val in test_values:
        print(f"{val}! = {factorial(val)}")
    
    # 测试异常情况
    try:
        factorial(-1)
    except ValueError as e:
        print(f"错误: {e}")