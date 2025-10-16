package main

import (
	"fmt"
	"sync"
	"time"
)

func printNumber(wg *sync.WaitGroup, num int) {
	defer wg.Done()
	time.Sleep(time.Millisecond * 10) // 稍微延迟，让并发效果更明显
	fmt.Println(num)
}

func main() {
	var wg sync.WaitGroup

	for i := 1; i <= 10; i++ {
		wg.Add(1)
		go printNumber(&wg, i)
	}

	wg.Wait()
	fmt.Println("All numbers printed!")
}