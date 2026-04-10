# trufflehog-scanner

Automated filesystem secrets scanner using [trufflehog](https://github.com/trufflesecurity/trufflehog), with a Claude Code skill to run scans and commit results on demand.

## Structure

```
bin/            trufflehog binary (gitignored, install via install.sh)
results/        JSON scan output, one file per run
exclude.txt     Paths excluded from scanning (/proc, /sys, /dev, etc.)
scan.sh         Run a full filesystem scan
install.sh      Download correct trufflehog binary for your platform
skill.md        Claude Code /trufflehog-scan slash command
```

## Quick start

```bash
# 1. Install binary
./install.sh

# 2. Run scan (requires sudo for full filesystem access)
sudo ./scan.sh

# 3. View results
cat results/scan-*.json | python3 -m json.tool | head -100
```

## Claude Code skill

Copy `skill.md` to your Claude commands directory to get a `/trufflehog-scan` slash command:

```bash
cp skill.md ~/.claude/commands/trufflehog-scan.md
```

Then run `/trufflehog-scan` in any Claude Code session to trigger a scan, summarise findings, and auto-commit results.

## Platforms

`install.sh` auto-detects: `linux/amd64`, `linux/arm64` (Raspberry Pi), `linux/armv6`.
