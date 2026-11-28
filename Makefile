.PHONY: all install format format-check analyze test test-ci fix upgrade

all: format-check analyze test

install:
	go mod download

format:
	gofmt -w .
	go tool goimports -w .

format-check:
	test -z "$$(gofmt -l .)"
	test -z "$$(go tool goimports -l .)"

analyze:
	go vet ./...
	go tool staticcheck ./...
	go tool govulncheck ./...

test:
	go test ./...

test-ci: format-check analyze
	go test -race -shuffle=on -v ./...

fix:
	gofmt -w .
	go tool goimports -w .
	go fix ./...

upgrade:
	go mod tidy
	go get -u ./...
	go mod tidy
