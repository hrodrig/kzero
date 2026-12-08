# kzero terminal demo — run from repository root:
#   make install && PATH="$(go env GOPATH)/bin:$PATH" bash -c "vhs docs/demo.tape"
#
# Prepend GOPATH/bin when invoking vhs so a stale Homebrew (or PATH) binary
# does not shadow the VERSION-built binary from `make install`.
# Use bash -c (not bare vhs from zsh).
#
# Do not record absolute host paths ($HOME, GOPATH, pwd). Demo config is
# repo-relative: docs/demo-kzero.yaml.
#
# Requires: vhs (https://github.com/charmbracelet/vhs), make, Go toolchain.
# Re-record after EVERY VERSION bump — `kzero version` must show the release.

Output docs/demo.gif

Require make

Set Shell "bash"
Env PS1 "\[\e[32m\]$ "
Env PS0 "\[\e[0m\]"
Set FontSize 14
Set Width 960
Set Height 640
Set Padding 20

Enter
Sleep 300ms

# Install VERSION-built binary to GOPATH/bin (go install is quiet)
Type "make install"
Enter
Sleep 2s

# Help
Type "kzero --help"
Enter
Sleep 2s

# Version (ldflags) — MUST match VERSION
Type "kzero version"
Enter
Sleep 1s

# Plan vs live cluster
Type "kzero diff --help"
Enter
Sleep 2s

# Analyze minimal demo config (repo-relative; no cluster mutations)
Type "kzero analyze --config docs/demo-kzero.yaml"
Enter
Sleep 2s

Type "exit"
Enter
Sleep 500ms
