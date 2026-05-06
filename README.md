# openclaw-social-media-skills

A collection of [OpenClaw](https://openclaw.ai) agent skills for social media automation.

## Skills

### [`x-posting`](./x-posting/SKILL.md)

Post, reply, follow, and engage on X (Twitter). Designed for consistent voice and tone across cron sessions — covers original posts, reply strategy, session logging, and what *not* to do.

**Features:**
- Session startup checklist (log review → notifications → engagement)
- Voice & tone guide (practitioner, not promoter)
- Product/project mention guidelines (organic, never as CTA)
- Optional TweetClaw integration for API-backed account checks, mention search, and monitoring
- Persistent session logging in `memory/x-post-log.md`

### [`xiaohongshu`](./xiaohongshu/SKILL.md)

Post image-based 图文笔记 to 小红书 (Xiaohongshu / RedNote) using [md2red](https://github.com/nowork-studio/md2red) to convert markdown to images. Also covers 互动维护 (notifications, replies, follow-backs) and stats reporting.

**Features:**
- Full end-to-end posting workflow (markdown → images → upload → publish)
- Critical upload workaround: must use button ref, not hidden file input
- Body text must be set via JS `evaluate`, not `type` (ProseMirror editor)
- Engagement and follow-back workflow
- Content moderation guidelines

## Usage

**One-Click Installation**

For a fully automated setup, simply run one command:

```bash
./setup.sh
```

This will automatically:
1. **Install OpenClaw** (if not already installed)
2. **Install the Skills** (`x-posting` and `xiaohongshu`)
3. **Configure Memory** (creates log templates in `~/.openclaw/memory/`)
4. **Configure Subagent** (creates a ready-to-use profile in `~/.openclaw/subagents/ social-media-agent.json`)

After running the script, open `~/.openclaw/memory/x-session-context.md` to customize your handles and identity. Then, you can launch OpenClaw using your new subagent.

## Requirements

- [OpenClaw](https://openclaw.ai) with browser tool (`profile=openclaw`)
- For xiaohongshu: [md2red](https://github.com/nowork-studio/md2red) installed locally

## License

MIT
