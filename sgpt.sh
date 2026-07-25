#!/bin/bash

STREAMING_CHUNK: Initializing configuration variables...

Before running this you have to install LLM in your system: "pip install shell-gpt"

CONFIG_DIR="$HOME/.config/shell_gpt"
CONFIG_FILE="$CONFIG_DIR/.sgptrc"
ACTIVATION_KEY=""
DEFAULT_MODEL="azure/gpt-4o"
USE_LITELLM="true"
API_BASE_URL="https://apiservice5lh2czy2mmcta.azure-api.net/ecc-sqmp-v1/"
AZURE_API_VERSION="2024-09-01-preview"
LEARNER_API_KEY="558f90f03d754238abc2567a1c20eb46"

STREAMING_CHUNK: Checking prerequisites before executing...

check_prerequisites() {
if ! command -v sgpt >/dev/null 2>&1; then
printf "Error: sgpt command not found.\n" >&2
printf "Please install ShellGPT first by running: pip install shell-gpt\n" >&2
return 1
fi
}

STREAMING_CHUNK: Handling authentication for Learner / Developer...

prompt_for_key() {
printf "Are you a Learner (L) or Developer (D)? [L/D]: "
read -r USER_TYPE

case "$USER_TYPE" in
    [lL])
        printf "Enter password verification: "
        read -rs PASSWORD
        printf "\n"
        if [ "$PASSWORD" = "4077" ]; then
            ACTIVATION_KEY="$LEARNER_API_KEY"
            printf "Learner authentication successful. Using default API key.\n"
        else
            printf "Error: Incorrect password. Access denied.\n" >&2
            return 1
        fi
        ;;
    [dD])
        printf "InternShield SGPT AI Integration\n"
        printf "Enter your API key: "
        read -rs ACTIVATION_KEY
        printf "\n"
        
        # API Key checking feature
        if [ -z "$ACTIVATION_KEY" ]; then
            printf "Error: API key cannot be empty.\n" >&2
            return 1
        fi
        
        if [ "$ACTIVATION_KEY" = "$LEARNER_API_KEY" ]; then
            printf "Developer verified with primary InternShield API key.\n"
        else
            printf "Developer custom API key accepted.\n"
        fi
        ;;
    *)
        printf "Error: Invalid choice. Please select 'L' or 'D'.\n" >&2
        return 1
        ;;
}


}

STREAMING_CHUNK: Writing to configuration file...

configure_sgpt() {
mkdir -p "$CONFIG_DIR" || { printf "Error: Failed to create config directory.\n" >&2; return 1; }

# Using single > for the first line ensures a clean overwrite if the file exists
printf "DEFAULT_MODEL=%s\n" "$DEFAULT_MODEL" > "$CONFIG_FILE"
printf "USE_LITELLM=%s\n" "$USE_LITELLM" >> "$CONFIG_FILE"
printf "OPENAI_API_KEY=%s\n" "$ACTIVATION_KEY" >> "$CONFIG_FILE"
printf "API_BASE_URL=%s\n" "$API_BASE_URL" >> "$CONFIG_FILE"

printf "ShellGPT configuration updated successfully.\n"


}

STREAMING_CHUNK: Setting and exporting environment variables...

export_env_variables() {
export AZURE_API_BASE="$API_BASE_URL"
export AZURE_API_VERSION="$AZURE_API_VERSION"
export OPENAI_API_KEY="$ACTIVATION_KEY"

printf "Environment variables set:\n"
printf "AZURE_API_BASE=%s\n" "$AZURE_API_BASE"
printf "AZURE_API_VERSION=%s\n" "$AZURE_API_VERSION"


}

STREAMING_CHUNK: Verifying environment configuration...

verify_env_variables() {
printf "Verifying environment variables...\n"
printf "AZURE_API_BASE: %s\n" "${AZURE_API_BASE:-"Not set"}"
printf "AZURE_API_VERSION: %s\n" "${AZURE_API_VERSION:-"Not set"}"
}

STREAMING_CHUNK: Triggering initial SGPT command...

execute_sgpt() {
printf "Executing sgpt command...\n"
sgpt "Hi" || { printf "sgpt command failed.\n" >&2; return 1; }
}

STREAMING_CHUNK: Main execution flow...

main() {
# 1. Verify system dependencies first
if ! check_prerequisites; then
return 1
fi

# 2. Get user authorization/keys
if ! prompt_for_key; then
    printf "Failed to initialize authentication. Exiting.\n" >&2
    return 1
fi

# 3. Configure the tool
if ! configure_sgpt; then
    printf "Configuration failed. Exiting.\n" >&2
    return 1
fi

# 4. Set up the environment and execute
export_env_variables
verify_env_variables
execute_sgpt


}

main
