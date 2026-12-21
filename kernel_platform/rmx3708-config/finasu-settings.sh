# File-only operation. The first argument is an existing config to update.
# Run after the vendor's defconfig check. Do not run make here.
rmx3708_apply_settings() {
    local target="$1" kernel="$2" fragment="$3" line
    local -a args=()
    [[ -f "$target" && -x "$kernel/scripts/config" && -r "$fragment" ]] || return 1
    while IFS= read -r line || [[ -n "$line" ]]; do
        if [[ "$line" =~ ^CONFIG_([A-Z0-9_]+)=y$ ]]; then
            args+=(--enable "${BASH_REMATCH[1]}")
        elif [[ "$line" =~ ^#\ CONFIG_([A-Z0-9_]+)\ is\ not\ set$ ]]; then
            args+=(--disable "${BASH_REMATCH[1]}")
        elif [[ -n "$line" ]]; then
            printf 'Unexpected option in %s: %s\n' "$fragment" "$line" >&2
            return 1
        fi
    done < "$fragment"
    (("${#args[@]}" > 0)) || return 1
    "$kernel/scripts/config" --file "$target" "${args[@]}" || return 1
    while IFS= read -r line; do
        [[ -z "$line" ]] || grep -Fxq "$line" "$target" || return 1
    done < "$fragment"
}
