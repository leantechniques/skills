# Lean TECHniques skills

Skills for AI coding agents that [Lean TECHniques](https://leantechniques.com) recommends to its clients. Add this marketplace once, then install the plugins you want.

## Install

**Claude Code**

```bash
claude plugin marketplace add https://github.com/leantechniques/skills.git
claude plugin install mattpocock-skills@leantechniques
```

**GitHub Copilot CLI**

```bash
copilot plugin marketplace add https://github.com/leantechniques/skills.git
copilot plugin install mattpocock-skills@leantechniques
```

To check your setup, install `hello-world@leantechniques` the same way and ask your agent to run hello-world.

Every change to this repo is test-installed in both of these tools. We list a tool as supported only after we have also tested it by hand. None are listed yet.

## Plugins

| Plugin | What it is | Source |
| --- | --- | --- |
| `mattpocock-skills` | 27 engineering skills by Matt Pocock | [mattpocock/skills](https://github.com/mattpocock/skills) (MIT) |
| `hello-world` | Confirms the marketplace works | this repo |

New to Matt's skills? Start with these:

- `grill-with-docs`: questions you about a plan until it holds up, and writes the decisions down.
- `tdd`: builds features and fixes bugs test-first.
- `diagnosing-bugs`: works through hard bugs step by step.
- `code-review`: checks a change against your coding standards and the original request. Run `setup-matt-pocock-skills` once in your repo first.

## Update

**Claude Code.** Reinstall the plugin. `claude plugin update` can miss changes when the plugin's version number has not changed.

```bash
claude plugin marketplace update leantechniques
claude plugin uninstall mattpocock-skills@leantechniques
claude plugin install mattpocock-skills@leantechniques
```

**GitHub Copilot CLI**

```bash
copilot plugin marketplace update leantechniques
copilot plugin update mattpocock-skills@leantechniques
```

## How we handle third-party plugins

We link to other people's plugins and do not copy them. Each link is fixed to an exact commit, so nothing changes until we review and merge an update. Before we add a plugin we check its license, read all of it, and use it on real work.

## License

[MIT](LICENSE). Provided as is, with no promise of support. Linked plugins keep their own licenses.
