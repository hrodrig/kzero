# kzero documentation

| Document | Purpose |
|----------|---------|
| [readme-badges.md](readme-badges.md) | Meanings of the status badges on the repository README |
| [deployment-models.md](deployment-models.md) | **Where to run kzero** — bastion-first (out-of-band); in-cluster optional |
| [scope-and-alternatives.md](scope-and-alternatives.md) | **When to use kzero** vs Helm, GitOps, scripts, provisioning, DR (by scope) |
| [../SPECIFICATIONS.md](../SPECIFICATIONS.md) | Behavior contract, config shape, and TDD baseline |
| [../ROADMAP.md](../ROADMAP.md) | Prioritized planned work and known gaps (in-repo source of truth) |
| [plan-1.0.0.md](plan-1.0.0.md) | **Gates complete** — **#32–#34**, **#42**; await validate → tag |
| [plan-1.1.0.md](plan-1.1.0.md) | **Shipped (v1.1.0)** — **#59** hooks, **#29** job/cronjob MVP, **#58** diff; **#29b** follow-up |
| [plan-0.9.x.md](plan-0.9.x.md) | **Done** — **v0.9.0**–**v0.9.2** bastion-first + stretch (**#43–#53**) |
| [plan-0.6.0.md](plan-0.6.0.md) | Implementation plan for **v0.6.0** (notify, preflight, verify, infra probe, slog) |
| [plan-0.8.x.md](plan-0.8.x.md) | **Done** — **0.8.x** band shipped in **v0.8.0** (API watchdog, notify delivery visibility, reset phase-boundary preflight) |
| [diagrams.md](diagrams.md) | Mermaid diagrams: CLI vs engine, phase ordering, `reset`, failure path |
| [demo-kzero.yaml](demo-kzero.yaml) | Minimal YAML used by [demo.tape](demo.tape) (VHS) |
| [demo.tape](demo.tape) | VHS tape to record [demo.gif](demo.gif) |
| [examples/pipeline-order-and-integrity.md](examples/pipeline-order-and-integrity.md) | Ordered `down` steps, `wait_for_ready` limits, per-step `post` examples |
| [examples/pvc-statefulset-data-strategy.md](examples/pvc-statefulset-data-strategy.md) | PVC / StatefulSet data patterns: scale→wait→delete, wipe, snapshot/`custom:`, init |
| [examples/diff.md](examples/diff.md) | **`kzero diff --phase up|down`** — plan vs live, drift exit codes, gate reset |
| [examples/notifications.md](examples/notifications.md) | **notify** channels, `kzero notify test`, env overrides, live vs dry-run |
| [examples/pipeline-network-loss.md](examples/pipeline-network-loss.md) | Long live **`reset`** on bastions: two-phase outage pattern, **v0.8.0** engine features + supplemental mitigations |
| [examples/infra-probe.md](examples/infra-probe.md) | **`infra_probe`** schema, checks, gate (`kzero probe`) |
| [examples/waiting-between-pipeline-steps.md](examples/waiting-between-pipeline-steps.md) | Wait between steps: Helm `--wait`, `post` on `release.*`, `wait_for_ready` |
| [examples/automation-and-pipelines.md](examples/automation-and-pipelines.md) | Stub → operator CI/cron docs in **[kzero-selfhosted](https://github.com/hrodrig/kzero-selfhosted)** |
| [examples/hooks/README.md](examples/hooks/README.md) | Stub → reference hook scripts in **kzero-selfhosted** |

**Operator deployment** (bastion, cron, docker run, kind e2e, hook scripts): **[kzero-selfhosted](https://github.com/hrodrig/kzero-selfhosted)** → [run/](https://github.com/hrodrig/kzero-selfhosted/tree/main/run).

Diagrams render on GitHub and in most Markdown viewers that support **Mermaid**.

## Terminal demo (VHS)

[`demo.tape`](demo.tape) drives [Charm VHS](https://github.com/charmbracelet/vhs) to record a short CLI walkthrough into `docs/demo.gif` (help, version, `diff --help`, `analyze` with [demo-kzero.yaml](demo-kzero.yaml)).

### Prerequisites

- [VHS](https://github.com/charmbracelet/vhs): e.g. `brew install vhs`
- Go toolchain + `make`

### Render the demo

From the **repository root** (same family pattern as gghstats/pgwd). **Do not** run `vhs docs/demo.tape` alone from interactive **zsh**/Oh My Zsh.

```bash
make install
PATH="$(go env GOPATH)/bin:$PATH" bash -c "vhs docs/demo.tape"
```

Prepend `$(go env GOPATH)/bin` so a stale Homebrew binary does not shadow the VERSION build. Demo config is repo-relative (`docs/demo-kzero.yaml`). Do not record absolute machine paths (`$HOME`, `GOPATH`, `pwd`).

Output: **`docs/demo.gif`**.

### When to re-record

Re-run after every **`VERSION`** bump (and when visible CLI output changes) so the GIF matches the release.
