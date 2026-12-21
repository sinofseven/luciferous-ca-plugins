#!/usr/bin/env bash
# kanban 未完了タスクチェック
# UserPromptSubmit hook として使用
# 未完了タスクがある場合はリマインドメッセージを stdout に出力し、Claude のコンテキストに挿入される

if [ -n "$CLAUDE_PROJECT_DIR" ]; then
    cd "$CLAUDE_PROJECT_DIR" || exit 0
fi

KANBAN_DIR="kanban"

if [ ! -d "$KANBAN_DIR" ]; then
    exit 0
fi

has_completion_heading() {
    awk '
        {
            sub(/\r$/, "")
            if (match($0, /^ ? ? ?(```+|~~~+)/)) {
                marker = substr($0, 1, RLENGTH)
                rest = substr($0, RLENGTH + 1)
                sub(/^ +/, "", marker)

                if (fence != "") {
                    if (substr(marker, 1, length(fence)) == fence && rest ~ /^[ \t]*$/)
                        fence = ""
                    next
                }

                if (marker ~ /^~/ || rest !~ /`/) {
                    fence = marker
                    next
                }
            }

            if (fence == "" && /^ ? ? ?##[ \t]+完了サマリー([ \t]+#+)?[ \t]*$/) {
                complete = 1
                exit
            }
        }
        END { exit !complete }
    ' "$1"
}

incomplete=()
for dir in "$KANBAN_DIR"/*/; do
    [ -d "$dir" ] || continue
    base="$(basename "$dir")"
    task_file="${dir}${base}.md"
    [ -f "$task_file" ] || continue
    if ! has_completion_heading "$task_file"; then
        incomplete+=("$base")
    fi
done

if [ ${#incomplete[@]} -gt 0 ]; then
    echo "kanban reminder: 未完了タスクがあります: ${incomplete[*]}"
    echo "作業が進んだら kanban/{xxxx}_{title}/log.md へ記録し、完了時は kanban ファイルへ完了サマリーを追記してください。"
fi
