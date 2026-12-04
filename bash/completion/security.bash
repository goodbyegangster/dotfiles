#!/usr/bin/env bash
#
# macOS の security コマンドのサブコマンドとオプションを補完する。
#
# Requirement Bash Version
#   GNU Bash 4.4 or later
#
# source して利用するため、シェルオプションは変更しない。

# ヘルプだけを参照し、キーチェーンの内容にはアクセスしない。
_security_completion() {
	local current=${COMP_WORDS[COMP_CWORD]}
	local command_index=1
	local subcommand candidates candidate
	COMPREPLY=()

	# グローバルオプションと -p のプロンプト引数を読み飛ばす。
	while ((command_index < COMP_CWORD)); do
		case ${COMP_WORDS[command_index]} in
			-p) command_index=$((command_index + 2)) ;;
			-*) command_index=$((command_index + 1)) ;;
			*) break ;;
		esac
	done

	if ((command_index == COMP_CWORD)) \
		|| [[ ${COMP_WORDS[command_index]} == help ]]; then
		if [[ $current == -* ]]; then
			candidates='-h -i -l -p -q -v'
		else
			candidates=$(/usr/bin/security help 2>&1 | awk '/^    [a-z]/ {print $1}')
		fi
	elif [[ $current == -* ]]; then
		subcommand=${COMP_WORDS[command_index]}
		candidates=$(
			/usr/bin/security help "$subcommand" 2>&1 \
				| awk '/^[[:space:]]+-[[:alnum:]][[:space:]]/ {print $1}'
		)
		candidates+=$'\n-h'
	else
		return 0
	fi

	while IFS= read -r candidate; do
		COMPREPLY+=("$candidate")
	done < <(compgen -W "$candidates" -- "$current")
}

complete -o default -F _security_completion security
