# plugins

Claude Code plugins by dglee-me.

| Plugin | Description |
|---|---|
| [dstack](./dstack) | Feature development workflow: requirements, design debate, approval, build, perspective review, refactor review, test. |

## Install

```
claude plugin marketplace add dglee-me/plugins
claude plugin install dstack@dglee-plugins
```

## dstack commands

`/dstack:all` runs every step in order. Each step can also run alone:
`/dstack:require`, `/dstack:architect`, `/dstack:approve`, `/dstack:build`, `/dstack:review`, `/dstack:refactor`, `/dstack:test`.
