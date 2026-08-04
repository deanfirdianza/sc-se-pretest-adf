package main

import (
	"bufio"
	"fmt"
	"os"
	"regexp"
	"strconv"
	"strings"
	"sync"
)

const (
	FLOAT_EXCEPTION string = "Float number is prohibited"
	CHAR_EXCEPTION  string = "Character is prohibited"
	RECEIVE_INPUT   bool   = false
	WORKER_COUNT    int    = 3
)

var EvenArray []int

func main() {
	if RECEIVE_INPUT {
		ok := ReceiveInputProcess()
		if !ok {
			return
		}
		var total int
		for _, v := range EvenArray {
			total += v
		}

		fmt.Printf("Total without using goroutines: %v\n", total)
		return
	}

	EvenArray = []int{10, 1, 10, 10, 10, 10, 10, 10, 10, 10}
	var numbers = make(chan int)
	var result = make(chan int)
	var wg sync.WaitGroup
	for i := 1; i <= WORKER_COUNT; i++ {
		wg.Add(1)
		go worker(i, numbers, result, &wg)
	}
	go func() {
		for _, v := range EvenArray {
			if v%2 == 0 {
				numbers <- v
			}
		}
		close(numbers)
	}()

	go func() {
		wg.Wait()
		close(result)
	}()

	var total int
	for r := range result {
		total += r
	}

	fmt.Printf("Total : %d\n", total)

}

func worker(id int, numbers <-chan int, result chan<- int, wg *sync.WaitGroup) {
	defer wg.Done()
	for num := range numbers {
		// fmt.Printf("worker %d add num %d \n", id, num)
		result <- num
	}
	// fmt.Printf("EOF worker %d\n", id)
}

func ReceiveInputProcess() bool {
	fmt.Printf("This is a program to sum all even int number that you'll provide\n")
	fmt.Printf("Rules : no float number, no char, only accept number divided by commas\n")

	// var Numbers []int
	var input string
	fmt.Printf("Enter your numbers divided by commas : ")
	scanner := bufio.NewScanner(os.Stdin)
	if scanner.Scan() {
		input = scanner.Text() // Captures everything including spaces
		fmt.Println("You typed:", input)
	}

	valid := ValidateRules(input)
	if !valid {
		return false
	}

	input, array := SplitCleanInput(input)

	sanitizedArray := RemoveEmptyValueArray(array)
	SanitizeArray(sanitizedArray, &EvenArray)
	return true
}

func SplitCleanInput(input string) (string, []string) {
	input = strings.ReplaceAll(input, " ", "")
	array := strings.Split(input, ",")
	return input, array
}

func SanitizeArray(sanitizedArray []string, evenArray *[]int) {
	for _, v := range sanitizedArray {
		vint, err := strconv.Atoi(v)
		if err != nil {
			fmt.Printf("Error convert string to int : %s\n", err.Error())
		}
		if vint%2 == 0 {
			*evenArray = append(*evenArray, vint)
		}
	}
}

func ValidateRules(input string) bool {
	validate := regexp.MustCompile(`^[,0-9\s]+$`).MatchString(input)
	if !validate {
		// if contain float
		if strings.Contains(input, ".") {
			fmt.Printf("%s\n", FLOAT_EXCEPTION)
		}
		// contain any char / spc char
		if regexp.MustCompile(`[a-zA-Z]`).MatchString(input) {
			fmt.Printf("%s\n", CHAR_EXCEPTION)
		}

		return false
	}
	return true
}

func RemoveEmptyValueArray(array []string) []string {
	sanitizedArray := array[:0]
	for _, v := range array {
		cleaned := strings.TrimSpace(v)
		if cleaned != "" {
			sanitizedArray = append(sanitizedArray, cleaned)
		}
	}
	return sanitizedArray
}
