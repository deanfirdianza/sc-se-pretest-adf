package main

import (
	"bufio"
	"fmt"
	"os"
	"regexp"
	"strconv"
	"strings"
)

const (
	FLOAT_EXCEPTION string = "Float number is prohibited"
	CHAR_EXCEPTION  string = "Character is prohibited"
)

func main() {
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
		return
	}

	fmt.Printf("Old Input : %s\n", input)
	// newinput := strings.TrimSpace(input)
	input = strings.ReplaceAll(input, " ", "")
	array := strings.Split(input, ",")
	sanitizedArray := RemoveEmptyValueArray(array)

	fmt.Printf("Replaced input are : %s\n", input)
	fmt.Printf("Arrayed input are : %v\n", sanitizedArray)
	fmt.Printf("Length input are : %v\n", len(sanitizedArray))

	var evenArray []int

	newFunction(sanitizedArray, &evenArray)
	fmt.Printf("Arrayed evenArr are : %v\n", evenArray)
	var total int
	for _, v := range evenArray {
		total += v
	}
	fmt.Printf("Total without using goroutines: %v\n", total)
}

func newFunction(sanitizedArray []string, evenArray *[]int) {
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
