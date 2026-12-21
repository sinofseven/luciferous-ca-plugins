# luciferous-ca-plugins

Claude CodeとCodex向けプラグイン集。複数のプラグインを提供する Marketplace。

## 含まれるプラグイン

- **kanban-kit** (v0.1.5): Kanban ワークフロー一式（タスク追加・実行スキル、未完了リマインド hook）
- **report-kit** (v0.1.5): ローカルドキュメント調査ワークフロー（タスク追加・実行スキル、未完了リマインド hook）

## インストール

### Claude Code

```bash
claude plugin marketplace add sinofseven/luciferous-ca-plugins
claude plugin install kanban-kit@luciferous-ca-plugins
claude plugin install report-kit@luciferous-ca-plugins
```

### Codex

```bash
$ codex plugin marketplace add sinofseven/luciferous-ca-plugins
$ codex plugin add kanban-kit@luciferous-ca-plugins
```

### プラグイン詳細

各プラグインの詳細は `plugins/{plugin-name}/README.md` を参照。

## ライセンス

MIT License © sinofseven
