# My Cursor Skills

Custom and modified [Cursor](https://cursor.com) agent skills for use with the [superpowers](https://github.com/obra/superpowers) plugin.

## Skills

**Original (fully custom):**

- **researching** — Focused exploration that compresses noise into a verifiable research document before design or planning.
- **spec-writing** — Turn designs into behavioral specifications with testable success criteria before implementation.
- **context-compaction** — Detect and fix context window degradation during long sessions via anchored summarization or milestone handoffs.

**Modified from superpowers:**

- **brainstorming** — Spec-writing integration, scope decomposition, design-for-isolation guidance, and opt-in visual companion.
- **writing-plans** — Spec input support, scope check, file structure mapping, full no-placeholders enforcement, and plan self-review.

## Prerequisites

- [Cursor](https://cursor.com) IDE
- [superpowers](https://github.com/obra/superpowers) plugin installed (provides the base skill set)

## Install

```bash
git clone git@github.com:JSarif/my-cursor-skills.git ~/my-cursor-skills
cd ~/my-cursor-skills
./install.sh
```

This copies the 5 skill directories into `~/.cursor/skills/`, overlaying the superpowers defaults where applicable.

To symlink instead (so edits in `~/.cursor/skills/` are reflected in the repo):

```bash
./install.sh --link
```

## Updating

```bash
cd ~/my-cursor-skills
git pull
./install.sh
```

## License

MIT. See [LICENSE](LICENSE) for details. `brainstorming` and `writing-plans` are derived from [superpowers](https://github.com/obra/superpowers) by Jesse Vincent (MIT).
