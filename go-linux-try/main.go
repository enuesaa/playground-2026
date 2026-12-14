package main

import (
	"context"
	"fmt"

	linux "github.com/goccy/go-linux"
)

func main() {
	machine, err := linux.New(linux.Config{})
	if err != nil {
		panic(err)
	}
	defer machine.Close()

	result, err := machine.Exec(context.Background(), "sh", "-c", "uname -sm && echo hello")
	if err != nil {
		panic(err)
	}
	fmt.Print(result.Stdout)
}
