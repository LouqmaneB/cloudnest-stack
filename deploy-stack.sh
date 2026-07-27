#!/bin/bash
set -e

# Configuration
STACK_NAME="compose-demo"
COMPOSE_FILE="docker-compose.yml"
ENV_FILE=".env"

# Colored output
print_success() {
    echo -e "\e[32m[OK]\e[0m $1"
}

print_error() {
    echo -e "\e[31m[FAIL]\e[0m $1"
}

print_info() {
    echo -e "\e[34m[INFO]\e[0m $1"
}

# Usage
usage() {
    echo "Usage: $0 {up|down|restart|status|logs}"
    exit 1
}

# Check if compose file exists
if [ ! -f "$COMPOSE_FILE" ]; then
    print_error "Compose file '$COMPOSE_FILE' not found!"
    exit 1
fi

# Check if .env exists
if [ ! -f "$ENV_FILE" ]; then
    print_error "Environment file '$ENV_FILE' not found!"
    exit 1
fi

# Main logic
case "$1" in
    up)
        print_info "Starting the stack..."
        docker-compose up -d
        print_success "Stack started. Access web at http://localhost:8080"
        ;;
    down)
        print_info "Stopping the stack..."
        docker-compose down
        print_success "Stack stopped."
        ;;
    restart)
        print_info "Restarting the stack..."
        docker-compose down
        docker-compose up -d
        print_success "Stack restarted."
        ;;
    status)
        docker-compose ps
        ;;
    logs)
        docker-compose logs -f
        ;;
    *)
        usage
        ;;
esac
