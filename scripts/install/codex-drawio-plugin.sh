#!/usr/bin/env bash
#
# Codex CLI 向けの drawio plugin をインストールする。
#
# Requirement Bash Version
#   GNU Bash 4.4 or later
#
set -Eeuo pipefail

# drawio のマーケットプレイスを登録して plugin をインストールする。
install() {
	if ! command -v codex >/dev/null 2>&1; then
		echo "Codex CLI is required. Run scripts/install/codex-cli.sh first." >&2
		return 1
	fi

	# https://github.com/jgraph/drawio-mcp/tree/main/plugins/codex/drawio#installation
	codex plugin marketplace add jgraph/drawio-mcp
	codex plugin add drawio@drawio
}

# Codex CLI 向けの drawio plugin のインストールを実行する。
main() {
	install
	echo "drawio plugin installed. Start a new Codex CLI session to use it."
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
	main "$@"
fi
