# luciferous-ca-plugins

Claude CodeとCodex向けプラグイン集。複数のプラグインを提供する Marketplace。

## 含まれるプラグイン

- **kanban-kit** (v0.1.1): Kanban ワークフロー一式（タスク追加・実行スキル、未完了リマインド hook）
- **report-kit** (v0.1.1): ローカルドキュメント調査ワークフロー（タスク追加・実行スキル、未完了リマインド hook）

## インストール

### Claude Code

このリポジトリを Claude Code Plugin Marketplace として追加し、プラグインをインストールする:

```bash
/plugin marketplace add sinofseven/luciferous-plugins-for-claude-code
/plugin install kanban-kit@luciferous-plugins
```

または、ローカルパスから追加する場合:

```bash
/plugin marketplace add /Users/yuta/space/private/luciferous-plugins-for-claude-code
/plugin install kanban-kit@luciferous-plugins
```

### Codex

### プラグイン詳細

各プラグインの詳細は `plugins/{plugin-name}/README.md` を参照。

## ライセンス

MIT License © sinofseven
