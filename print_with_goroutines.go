package main

import (
	"fmt"
	"sync"
)

func printNumber(num int, wg *sync.WaitGroup) {
	defer wg.Done() // 完成时通知WaitGroup
	fmt.Println(num)
}

func main() {
	var wg sync.WaitGroup
	
	for i := 1; i <= 10; i++ {
		wg.Add(1) // 增加WaitGroup计数
		go printNumber(i, &wg)
	}
	
	wg.Wait() // 等待所有goroutine完成
}