# SETUP_NOTES.md — Portfolio dev environment (Windows)

Last updated: 2026-12-10

## Machine
- Windows, 64-bit (x64), device: desktop-6j9qb3q
- Claude desktop app: installed

## Status
| Stage | Item | Status | Version |
|---|---|---|---|
| 1 | Inspect system | Done: winget found; code, git, node, npm, claude missing | winget v1.30.320 |
| 2 | VS Code | Done (verified, x64) | 1.149.0 |
| 2 | Git for Windows + Git Bash | Done (verified; Git Bash at C:\Program Files\Git\bin\bash.exe) | 2.56.1.windows.2 |
| 3 | Node.js LTS + npm | Done (verified; execution policy CurrentUser = RemoteSigned) | Node v26.15.0, npm 11.21.3 |
| 4 | Claude Code CLI | Done (native installer, auto-updates; PATH fine after restart) | 2.1.332 |
| 5 | Claude Code sign-in (Claude Pro) | Done (/status: Login method = Claude Pro account) | |
| 6 | VS Code terminal + extensions + Git config | Done (git user Namrabutt72, default branch main, editor VS Code; extensions: Claude Code, Prettier) | Prettier 12.4.0 |
| 7 | Test project (Vite, vanilla JS) | Done (files in C:\Users\User\Projects\portfolio) | Vite 8.4.2 |
| 8 | localhost check in browser | Done (http://localhost:5173 loads) | |

## Decisions
- Installer: winget (Windows' official package manager), official sources only
- Claude Code: official native installer (`irm https://claude.ai/install.ps1 | iex`)

## Daily workflow
1. Open the project: in PowerShell, `code $HOME\Projects\portfolio`
2. Start the website: in VS Code's terminal, `npm run dev`, then open http://localhost:5173 (leave that terminal running)
3. Open a second terminal (the + in the terminal panel) and run `claude` to ask Claude Code for changes
4. Save progress: `git add .` then `git commit -m "describe the change"`
5. Stop the website: Ctrl + C in the `npm run dev` terminal

## Next
- First Git commit of the starter project
- Build the real portfolio with Claude Code
- Later: create a free GitHub account, push the project, deploy free (e.g. GitHub Pages, Netlify or Vercel)

## Pending / notes
- Note: in Windows PowerShell, use `$HOME` (not `~`) with the `code` command
- Skip the GitHub Copilot sign-in in VS Code; Claude Code is the AI assistant here
- Project folder: C:\Users\User\Projects\portfolio
- Done: added C:\Users\User\.local\bin to User PATH (verified True)
- Later (optional): 3 MCP servers need auth in Claude Code (/mcp); not needed for the website
- Open PowerShell normally, not as Administrator (the prompt showed C:\WINDOWS\System32)
- Stage 6: set VS Code as Git's default editor (Git installs with Vim as default)
