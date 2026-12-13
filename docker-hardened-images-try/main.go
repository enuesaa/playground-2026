package main

import "net/http"

func main() {
	mux := http.NewServeMux()

	mux.HandleFunc("GET /", func(w http.ResponseWriter, r *http.Request) {
		w.Header().Set("Content-Type", "text/plain; charset=utf-8")
		w.Write([]byte("Hello\n"))
	})

	if err := http.ListenAndServe(":8080", mux); err != nil {
		panic(err)
	}
}
