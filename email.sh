#!/bin/bash

# Function to check email format
is_valid_email() {
    local email="$1"
    # Basic regex for email format validation
    if [[ "$email" =~ ^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$ ]]; then
        return 0  # valid
    else
        return 1  # invalid
    fi
}

# Ask user for email
read -p "Enter email to validate: " email_input

# Validate
if is_valid_email "$email_input"; then
    echo "✅ aaiye bhaisahab 😚."
else
    echo "❌ abe chal naa chutiye 😠."
fi
