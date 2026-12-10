cp -R "$(dirname "$0")/track-record" "$HOME/"
cp -R "$(dirname "$0")/vault" "$HOME/"
mkdir -p "$HOME/.config/second-brain"
printf '{"vault": "%s/vault"}\n' "$HOME" > "$HOME/.config/second-brain/config.json"
