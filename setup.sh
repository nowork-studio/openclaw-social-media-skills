#!/bin/bash
set -e

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}=== OpenClaw Social Media Skills Auto-Configuration ===${NC}"

# 1. Install OpenClaw
echo -e "\n${BLUE}[1/4] Checking OpenClaw installation...${NC}"
if ! command -v openclaw &> /dev/null; then
    echo "OpenClaw not found. Installing..."
    if command -v npm &> /dev/null; then
        echo "Found npm, installing globally..."
        npm install -g openclaw@latest
    else
        echo "npm not found, trying the setup script..."
        curl -fsSL https://openclaw.ai/install.sh | bash
    fi
else
    echo -e "${GREEN}✓ OpenClaw is already installed ($(openclaw --version || echo 'version unknown')).${NC}"
fi

# Set base OpenClaw directory
OC_DIR="${HOME}/.openclaw"

# 2. Install Skills
echo -e "\n${BLUE}[2/4] Installing skills...${NC}"
mkdir -p "${OC_DIR}/skills"
cp -r x-posting "${OC_DIR}/skills/"
cp -r xiaohongshu "${OC_DIR}/skills/"
echo -e "${GREEN}✓ Skills installed to ${OC_DIR}/skills/${NC}"

# 3. Configure Memory
echo -e "\n${BLUE}[3/4] Configuring memory...${NC}"
mkdir -p "${OC_DIR}/memory"

touch "${OC_DIR}/memory/x-post-log.md"
if [ ! -s "${OC_DIR}/memory/x-post-log.md" ]; then
    echo "# X Posting Log" > "${OC_DIR}/memory/x-post-log.md"
    echo "## Patterns" >> "${OC_DIR}/memory/x-post-log.md"
    echo "- (What works, what doesn't, follower history)" >> "${OC_DIR}/memory/x-post-log.md"
fi

touch "${OC_DIR}/memory/x-session-context.md"
if [ ! -s "${OC_DIR}/memory/x-session-context.md" ]; then
    echo "# X Session Context" > "${OC_DIR}/memory/x-session-context.md"
    echo "- **Handle:** @your_handle" >> "${OC_DIR}/memory/x-session-context.md"
    echo "- **X Premium:** active" >> "${OC_DIR}/memory/x-session-context.md"
    echo "- **Language:** English" >> "${OC_DIR}/memory/x-session-context.md"
    echo "- **Identity:** Software Engineer, builder." >> "${OC_DIR}/memory/x-session-context.md"
fi

touch "${OC_DIR}/memory/xiaohongshu-log.md"
if [ ! -s "${OC_DIR}/memory/xiaohongshu-log.md" ]; then
    echo "# Xiaohongshu Log" > "${OC_DIR}/memory/xiaohongshu-log.md"
fi

echo -e "${GREEN}✓ Memory configured in ${OC_DIR}/memory/${NC}"

# 4. Configure Subagent
echo -e "\n${BLUE}[4/4] Configuring subagent...${NC}"
mkdir -p "${OC_DIR}/subagents"

cat > "${OC_DIR}/subagents/social-media-agent.json" << EOL
{
  "name": "SocialMediaAgent",
  "description": "An autonomous agent managing X and Xiaohongshu posting and engagement.",
  "skills": [
    "x-posting",
    "xiaohongshu"
  ],
  "memory": [
    "${OC_DIR}/memory/x-session-context.md",
    "${OC_DIR}/memory/x-post-log.md",
    "${OC_DIR}/memory/xiaohongshu-log.md"
  ]
}
EOL

echo -e "${GREEN}✓ Subagent configured at ${OC_DIR}/subagents/social-media-agent.json${NC}"

echo -e "\n${GREEN}=== Setup Complete! ===${NC}"
echo "You can now run OpenClaw and tell it to use the 'SocialMediaAgent'."
echo "Don't forget to edit your configuration in ${OC_DIR}/memory/x-session-context.md"
