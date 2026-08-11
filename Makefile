.PHONY: build run clean tidy docker-build docker-run

# Nama file binary yang dihasilkan
APP_NAME=go-notifwa

build:
	@echo "=> Building $(APP_NAME)..."
	@go build -o $(APP_NAME) .

run:
	@echo "=> Running $(APP_NAME)..."
	@go run .

clean:
	@echo "=> Cleaning up..."
	@rm -f $(APP_NAME)

tidy:
	@echo "=> Tidying up Go modules..."
	@go mod tidy

docker-build:
	@echo "=> Building Docker image..."
	@docker build -t $(APP_NAME) .

docker-run:
	@echo "=> Running Docker container with volume mounts..."
	@touch examplestore.db
	@docker run -d \
		--name $(APP_NAME) \
		-p 8088:8088 \
		-v $(PWD)/.env:/app/.env \
		-v $(PWD)/examplestore.db:/app/examplestore.db \
		--restart unless-stopped \
		$(APP_NAME)
