# Changelog

<a id="top"></a>

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

[↑ Back to top](#top)

## [Unreleased]

### Security

- **Run log / probe cache permissions:** create directories with `0700` and files with `0600` instead of world-readable `0755`/`0644`.
- **Run log redaction:** tee to disk through `redact.String` so Bearer tokens, `*_TOKEN=`/`*_SECRET=` env dumps, and credentialed URLs are scrubbed before append.
- **Install checksum verify:** require an exact checksum line for the downloaded artifact; drop `sha256sum --ignore-missing` fail-open on Linux.

[↑ Back to top](#top)

## [1.1.7] - 2026-12-08

### Security

- **Sigstore bundle:** GoReleaser signs `checksums.txt` as `checksums.txt.sigstore.json` (`cosign sign-blob --bundle`) instead of legacy `.sig`/`.pem`.
- **Verified install script:** add `scripts/install.sh` with fail-closed SHA-256 checksums and optional cosign bundle verify.
- **GoReleaser:** bump to **v2.20.3**.

### Changed

- **README / man pages / BSD ports:** version badge and packaging pins synced to **1.1.7**.
- **VHS demo** (`docs/demo.gif`): regenerated so `kzero version` shows **1.1.7**.

[↑ Back to top](#top)

## [1.1.6] - 2026-12-07

### Fixed

- **Live retry:** treat apiserver / dqlite `"database is locked"` (gRPC `Unknown`) as retriable so configured `retry.attempts` apply instead of aborting a mid-pipeline `reset` / `down` / `up` (#25).

### Security

- **`golang.org/x/net` floor:** raise replace pin **v0.60.0 → v0.62.0** with `check-x-net-pin` CI gate; pin GitHub Actions by SHA; pin `govulncheck` / `gocyclo` / Grype; enforce coverage gate in CI.

### Changed

- **README / man pages / BSD ports:** version badge and packaging pins synced to **1.1.6**.
- **VHS demo** (`docs/demo.gif`): regenerated so `kzero version` shows **1.1.6**; tape homologated to the gghstats install/`PATH` pattern.

[↑ Back to top](#top)

## [1.1.5] - 2026-11-21

### Security

- **Go toolchain:** bump minimum Go **1.27.3 → 1.27.4** (`go.mod`, `Dockerfile` builder `golang:1.27.4-alpine3.24`). README Go badge synced. CI reads the version from `go.mod`. Clears stdlib / toolchain findings fixed in [Go 1.27.4](https://go.dev/doc/devel/release#go1.27.4) (incl. [GO-2026-6854](https://pkg.go.dev/vuln/GO-2026-6854), [GO-2026-6851](https://pkg.go.dev/vuln/GO-2026-6851), and related `cmd/go` / `net/http` CVEs through CVE-2026-97054) (#32).

[↑ Back to top](#top)

## [1.1.4] - 2026-11-08

### Security

- **Go toolchain:** bump minimum Go **1.26.6 → 1.27.3** (`go.mod`, `Dockerfile` builder `golang:1.27.3-alpine3.24`). README Go badge synced. CI reads the version from `go.mod`. Indirect **`golang.org/x/net`** **v0.58.0 → v0.60.0** (with it: `golang.org/x/crypto` v0.57.0, `sync` v0.23.0, `sys` v0.48.0, `term` v0.46.0, `text` v0.42.0). Clears govulncheck and Grype High on the 1.26.6 image: [GO-2026-6809](https://pkg.go.dev/vuln/GO-2026-6809) (`crypto/x509`, fixed in Go 1.27.3), and [GO-2026-6617](https://pkg.go.dev/vuln/GO-2026-6617), [GO-2026-6613](https://pkg.go.dev/vuln/GO-2026-6613), [GO-2026-6612](https://pkg.go.dev/vuln/GO-2026-6612), [GO-2026-6611](https://pkg.go.dev/vuln/GO-2026-6611), [GO-2026-6610](https://pkg.go.dev/vuln/GO-2026-6610), [GO-2026-6608](https://pkg.go.dev/vuln/GO-2026-6608), [GO-2026-6607](https://pkg.go.dev/vuln/GO-2026-6607), [GO-2026-6605](https://pkg.go.dev/vuln/GO-2026-6605), [GO-2026-6603](https://pkg.go.dev/vuln/GO-2026-6603) (stdlib fixed in Go 1.26.9 / 1.27.2; `x/net` fixed in v0.60.0) (#27).

### Fixed

- **GoReleaser:** drop the Homebrew cask quarantine hook. Rewriting the Ruby `post.install` as `install_steps` would keep the same unsigned-binary workaround, and GoReleaser **v2.19** rejects the old hook. The README keeps the manual `xattr` lines. Release workflow pins GoReleaser **v2.19.0** instead of `latest` (#26).

[↑ Back to top](#top)

## [1.1.3] - 2026-09-27

### Security

- Bump indirect **`google.golang.org/grpc`** `v1.83.1` → **`v1.83.2`** (Dependabot [#12](https://github.com/hrodrig/kzero/security/dependabot/12) / [GHSA-2v4p-qf9q-27wj](https://github.com/advisories/GHSA-2v4p-qf9q-27wj)): gRPC-Go xDS DoS when `:authority` / `Host` headers are missing (#21).
- Bump indirect **`go.opentelemetry.io/otel/sdk`** (and `otel` / `metric` / `trace`) `v1.44.0` → **`v1.45.0`** (Dependabot [#13](https://github.com/hrodrig/kzero/security/dependabot/13) / [GHSA-8wmf-6v46-5gfg](https://github.com/advisories/GHSA-8wmf-6v46-5gfg)): OpenTelemetry-Go exporter config logging may leak endpoint URLs (#21).

[↑ Back to top](#top)

## [1.1.2] - 2026-09-26

### Added

- Opt-in bastion pipeline log file: `run.log_dir` / `run.log_file`, env `KZERO_RUN_LOG_*`, flags `--log-dir` / `--log-file` (#10). Unset = stdout/stderr only.

### Security

- Bump indirect **`google.golang.org/grpc`** `v1.82.1` → **`v1.83.1`** (Dependabot [#9](https://github.com/hrodrig/kzero/security/dependabot/9)–[#11](https://github.com/hrodrig/kzero/security/dependabot/11)): [CVE-2026-84304](https://github.com/advisories/GHSA-vp52-pcj8-j9qc), [CVE-2026-84445](https://github.com/advisories/GHSA-2v4p-qf9q-27wj), [CVE-2026-84303](https://github.com/advisories/GHSA-qc2q-p7wx-3px3) (#14, #15, #16).

### Changed

- Branch policy matches pgwd / gghstats: topic branch → PR into `develop`; no direct push to `develop` or `main`. After `develop` → `main`, sync `main` into `develop` so the next release PR is not out-of-date.

### Fixed

- Homebrew cask: drop deprecated `url.verified` from GoReleaser `homebrew_casks` so this tagged release republishes [homebrew-kzero](https://github.com/hrodrig/homebrew-kzero) without that warning (#9). `postflight` → `postflight_steps` still waits on upstream GoReleaser.

[↑ Back to top](#top)

## [1.1.1] - 2026-09-02

### Security

- **Go toolchain:** bump minimum Go to **1.26.6** (`go.mod`, `Dockerfile`) — addresses Grype **High** stdlib findings on **1.26.5** images: [GO-2026-5026](https://pkg.go.dev/vuln/GO-2026-5026), [GO-2026-5972](https://pkg.go.dev/vuln/GO-2026-5972), [GO-2026-6088](https://pkg.go.dev/vuln/GO-2026-6088), [GO-2026-6090](https://pkg.go.dev/vuln/GO-2026-6090), [GO-2026-5942](https://pkg.go.dev/vuln/GO-2026-5942), and [GO-2026-6218](https://pkg.go.dev/vuln/GO-2026-6218) (**Medium**).

[↑ Back to top](#top)

## [1.1.0] - 2026-08-01

### Added

- **`kzero diff` (#58):** compare `pipelines.up` or `pipelines.down` desired state to the live cluster (`--phase up|down`, default **up**). Replicas, CronJob suspend, PVC/Job/release presence; exit **2** on drift. Cookbook: [docs/examples/diff.md](docs/examples/diff.md).
- **`job` / `cronjob` steps (#29 MVP):** always-native compact refs — **`cronjob.<ns>/<name>`** suspends on **down** / resumes on **up**; **`job.<ns>/<name>`** deletes on **down** and creates from **`manifest:`** on **up** (optional **`wait_for_complete`**, default true). Doctor SelfSubjectAccessReview covers batch Job/CronJob verbs. Generic CRD patch deferred (**#29b**).

### Changed

- **Dependencies:** bump transitive **`google.golang.org/grpc`** to **v1.82.1** (Dependabot [#8](https://github.com/hrodrig/kzero/security/dependabot/8) / [GHSA-hrxh-6v49-42gf](https://github.com/advisories/GHSA-hrxh-6v49-42gf); via Helm → distribution → OTel).
- **Helm SDK (#59):** migrate **`helm.sh/helm/v3`** → **`helm.sh/helm/v4` v4.2.3**; align **`k8s.io/{api,apimachinery,client-go}`** to **v0.36.x**. Wait semantics use Helm **`WaitStrategy`** (`StatusWatcher` when chart wait is enabled). Host **`helm` CLI v3** remains fine for **`run.execution: shell`**.
- **Security:** drop **GO-2026-5932** from **`.govulncheck-ignore.yaml`** / **`.grype.yaml`** (Helm v4 uses **ProtonMail/go-crypto**; no openpgp call path).

[↑ Back to top](#top)

## [1.0.2] - 2026-07-31

### Added

- **`command.shell` (#56):** opt-in interpreter for phase hooks, per-step **`pre`/`post`**, **`custom:`**, and shell-path **`release.*`** `.sh` scripts (default **`/bin/sh`**; shebang still ignored). Env **`KZERO_COMMAND_SHELL`**. **`kzero doctor`** checks the interpreter when hooks/scripts are configured.

### Changed

- **Dependencies:** bump transitive `golang.org/x/crypto` to **v0.54.0** (and related `golang.org/x/*`) — Grype hygiene for **GO-2026-5932** (Helm `openpgp`); same approach as groot.
- **Grype:** `.grype.yaml` ignore rules for containerd v2-only advisories (**GO-2026-5064**, **GO-2026-5338**, **GO-2026-5622**) and **GO-2026-5932** until Helm SDK v4 (#59); mirrors `.govulncheck-ignore.yaml`.

### Removed

- **README:** drop retired Go Report Card badge (service retired).
- **README:** badge meanings moved to [docs/readme-badges.md](docs/readme-badges.md); intro states problem/solution.

[↑ Back to top](#top)

## [1.0.1] - 2026-07-15

### Fixed

- **Retry / subprocess taxonomy:** treat **`connection lost`** and **`http2: client connection lost`** (client-go mid-stream drops on slow/remote APIs) as transient — live per-step **`retry`** and **`WrapSubprocess`** **`ErrTransient`** now match those strings.

[↑ Back to top](#top)

## [1.0.0] - 2026-07-15

### Added

- **Kind CI (#34):** [`testing/kind/`](testing/kind/) — minimal Deployment live **down**/**up** (`native`); GHA job **`integration-kind`** (`timeout-minutes: 20`); flake policy in README. Full lab stays in **kzero-selfhosted**.
- **Exit codes (#42):** stable process codes **0–4** via [`internal/exitcode`](internal/exitcode) (groot-style wrap): config **1**, Kubernetes **2**, executor **3**, notify delivery **4**; SPEC §5 + man `EXIT STATUS`.
- **CLI exit coverage (#42):** cobra **`Execute`** paths for codes **1–4** (`analyze` cluster FAIL→2, native dry-run API fail→3, `notify test` POST fail→4, bad event/no channel→1).
- **Docs (#33):** [docs/examples/pvc-statefulset-data-strategy.md](docs/examples/pvc-statefulset-data-strategy.md) — PVC / StatefulSet data patterns (scale→wait→delete, wipe, snapshot/`custom:`, init); linked from SPEC/README.
- **Planning:** [docs/plan-1.0.0.md](docs/plan-1.0.0.md) — **1.0.0** stable-contract band (**#32–#34**, **#42**); [docs/plan-1.1.0.md](docs/plan-1.1.0.md) for post-1.0.

### Changed

- **Default `run.execution` (#32):** when omitted, **`native`** (was **`shell`**). Migration: keep **`.sh`** Helm releases → set **`run.execution: shell`** (or **`auto`**); prefer **`<release>.yaml`** + SDK on the default path. Sample/schema/SPEC/README updated.
- **SPEC:** document that hooks / **`custom:`** / shell **`release.*`** scripts always run as **`/bin/sh <path>`** (shebang ignored); must be POSIX-safe (Ubuntu **dash** vs bashisms such as **`pipefail`**). Contract index band **1.0.0**; **`require_delivery`** covers **`pipeline.error`** and **`pipeline.stalled`**.
- **Notifications cookbook:** exit-code / **`require_delivery`** guidance; **`pipeline.stalled`** in events; fix bad **`--event error`** → **`pipeline.error`**; sample YAML shows **`require_delivery`**.
- **README:** stable-contract highlights; exit codes; `doctor`/`completion`; product kind CI; notify guidance; out-of-band hero banner (`docs/kzero-hero-oss.svg`/`.png`).
- **`make help`:** sectional colored output (pgwd-style); **`NO_COLOR=1`** disables ANSI.

### Fixed

- **CLI tests:** drop `t.Parallel` from completion tests that call `newRootCmd` — global Viper/`cobra.OnInitialize` raced under CI `go test -race`.

[↑ Back to top](#top)

## [0.9.2] - 2026-07-11

### Added

- **JSON Schema (#51):** **[configs/kzero.schema.json](configs/kzero.schema.json)** for editor autocomplete (`schema_version` **1.0**); sample YAML Language Server hint; SPEC/README notes (runtime validation remains the Go loader).
- **Shell completion (#53):** **`kzero completion <bash|zsh|fish|powershell>`** — strict shell arg validation (invalid/missing → non-zero), script on stdout; README one-liners and man page entry.
- **`kubectl-kzero` plugin (#52):** second release binary (same `cmd/kzero`) for **`kubectl kzero …`**; GoReleaser archives/packages/Homebrew; **`make install-kubectl-plugin`**; version line shows entry-point label.
- **`kzero doctor` (#49):** config + binary PATH checks + API ping + pipeline workload existence + SelfSubjectAccessReview RBAC hints; **`--output text|json`**; non-zero exit on errors.

### Changed

- **Retry backoff (#50):** live per-step retry waits use **full jitter** uniformly in **`[0, exponential]`** (still capped at **2m**) so concurrent runs do not align on the same delay.
- **Docs (#48):** README trim + Cosign verify examples; retry table documents full jitter.

[↑ Back to top](#top)

## [0.9.1] - 2026-07-11

### Security

- **Dependencies:** bump transitive `oras.land/oras-go/v2` to **v2.6.2** (Helm OCI) — closes Dependabot **#6** / [GHSA-fxhp-mv3v-67qp](https://github.com/advisories/GHSA-fxhp-mv3v-67qp) ([CVE-2026-50163](https://www.cve.org/CVERecord?id=CVE-2026-50163)); Grype oras ignore removed (patched).
- **`make security`:** document **GO-2026-5932** (Helm transitive `openpgp`) in `.govulncheck-ignore.yaml`; containerd v2-only entries unchanged.

### Changed

- **Go toolchain:** bump minimum Go to **1.26.5** (`go.mod`, `Dockerfile`) — addresses [GO-2026-4970](https://pkg.go.dev/vuln/GO-2026-4970) and [GO-2026-5856](https://pkg.go.dev/vuln/GO-2026-5856) (stdlib) reported by Grype on `golang:1.26.4` images.
- **Docker:** final stage `gcr.io/distroless/static-debian13:nonroot` (`Dockerfile`, `Dockerfile.release`) — Debian 12 base EOL.

### Fixed

- **Validate client factory:** replace mutable **`DefaultClientFactory`** with thread-safe **`ClientFactoryDefault()`** / **`SwapDefaultClientFactory()`**.
- **Engine preflight tests:** inject **`Engine.PreflightFactory`** so parallel live **`RunDown`** tests do not clobber the process-wide factory before the pipeline step starts.

[↑ Back to top](#top)

## [0.9.0] - 2026-07-08

### Added

- **E2E smoke in CI (#45):** `testing/smoke/smoke.sh` — build, `analyze`, dry-run `down`, `--print-sample-config`; GitHub Actions job `e2e-smoke`.
- **Watchdog mid-wait tests (#46):** engine integration tests with fake API server (`watchdog_midwait_test.go`, `live_progress_test.go`) — API unreachable during blocking step; throttled progress on context cancel.
- **SPEC contract index (#47):** operator-facing implemented / out-of-scope / deferred table in [SPECIFICATIONS.md](SPECIFICATIONS.md) §2.1.
- **Graceful shutdown (0.9.x #44):** **`SIGINT`** / **`SIGTERM`** cancel **`down`** / **`up`** / **`reset`** / **`probe`** pipeline context; engine logs last hook or step on user interrupt (distinct from API watchdog **`pipeline.stalled`**).
- **`kzero target --output slug` (0.9.x):** print a filesystem-safe cluster slug for wrapper log filenames (`kzero-<cmd>-<slug>-<timestamp>.log`).
- **`notify.require_delivery` engine wiring (0.9.x #43):** when **`true`**, failed **`pipeline.error`** or **`pipeline.stalled`** notify POST fails the pipeline (wraps the original error); removed from **`kzero analyze`** Deferred summary.
- **Operator docs:** [docs/deployment-models.md](docs/deployment-models.md) — bastion-first (out-of-band) deployment model; in-cluster Job documented as optional, not recommended for destructive **`reset`** when API reliability is uncertain.
- **Planning:** [docs/plan-0.9.x.md](docs/plan-0.9.x.md) — **0.9.x** band (**#43–#51**) bastion-first hardening; ROADMAP strategic direction updated.

### Changed

- **Man page:** `contrib/man/man1/kzero.1` `.TH` version synced to **v0.9.0**; `make release-check` fails on mismatch with **`VERSION`**.
- **ROADMAP / SPEC / README:** cross-links to deployment models; **`run.execution: native`** framed for bastions and optional in-cluster packaging.
- **docs/deployment-models.md:** quick decision matrix, stronger in-cluster warning, bastion **`docker run`** example, decision flowchart.
- **docs/plan-0.9.x.md:** priority tiers (0.9.0 vs 0.9.1), no-regression criterion for in-cluster, PR order (**#44** before **#43**).
- **Dependencies:** bump transitive `oras.land/oras-go/v2` to **v2.6.1** (Helm OCI); Grype ignore for **GHSA-fxhp-mv3v-67qp** until upstream **v2.6.2** (see `.grype.yaml`).
- **`make security`:** govulncheck known false positives (containerd v2-only CRI checkpoint on v1 module) filter to **PASS** with pending-upstream note (`.govulncheck-ignore.yaml`).
- **CI / release gates:** Grype uses `.grype.yaml`; `security.yml` passes `-c .grype.yaml`; job `e2e-smoke` in `ci.yml`.

### Fixed

- **API watchdog client:** probe `/healthz` via `rest.HTTPClientFor` and a direct GET (previously `rest.RESTClientFor` required `GroupVersion` / `NegotiatedSerializer` and disabled the watchdog silently with a normal kubeconfig).

[↑ Back to top](#top)

## [0.8.1] - 2026-06-29

### Fixed

- **`kzero analyze` deferred warning**: remove incorrect Deferred message for **`run.api_watchdog.enabled`** now that the engine watchdog ships in **v0.8.0**; **`notify.require_delivery`** warning text updated to match current behavior (**#35** logs **`[ERR]`**; pipeline fail-fast on delivery error still deferred).

### Changed

- **Docs:** post-**v0.8.0** sync for [pipeline-network-loss.md](docs/examples/pipeline-network-loss.md), [docs/README.md](docs/README.md), and related operator cookbooks (no longer “until **0.8.0**”).

[↑ Back to top](#top)

## [0.8.0] - 2026-06-29

### Added

- **API watchdog** (`run.api_watchdog`): periodic Kubernetes API reachability check during live `down`/`up`/`reset`. Configurable `interval`, `fail_after`. When cumulative unreachability exceeds `fail_after`, the running pipeline step is cancelled and `pipeline.stalled` is dispatched (**#36**, **#39**).
- **`pipeline.stalled` notify event**: distinct event type for API watchdog trips (vs step failure). Separate Slack color (dark orange) and title. Support in `kzero notify test --event stalled` (**#41**).
- **Reset phase-boundary preflight**: after `down` completes and before `up` begins in `kzero reset`, re-run the API preflight check (**#37**).
- **Throttled progress logs**: during long waits (rollout wait, Helm install/uninstall, release scripts), emit `[INF]` lines every 30s: step ref, elapsed time (**#38**).
- **`run.api_watchdog` and `notify.require_delivery` schema**: YAML parsing + `KZERO_RUN_API_WATCHDOG_*` / `KZERO_NOTIFY_REQUIRE_DELIVERY` env overrides. Surfaced in `kzero analyze` Deferred summary until the engine fully wires `require_delivery` (**#39**).

### Fixed

- **Notify dispatch failures now logged**: `_ = notify.Dispatch(...)` replaced with error handling across all three call sites (CLI `EventStart`/`EventSuccess`, engine `EventError`). Failed notify POSTs produce `[ERR]` log lines with redacted webhook URLs (**#35**).

[↑ Back to top](#top)

## [0.7.4] - 2026-06-16

### Added

- **`kzero --print-sample-config`** — writes sample YAML to stdout (same as `configs/kzero.sample.yml`); documented in README and SPECIFICATIONS.
- **Planning:** [docs/plan-0.8.x.md](docs/plan-0.8.x.md) — **0.8.x** band (API watchdog, notify delivery visibility, reset phase preflight) from production network-loss incident learnings; [docs/examples/pipeline-network-loss.md](docs/examples/pipeline-network-loss.md) operator mitigations until **0.8.0**.

### Changed

- **README:** install examples and Docker pin updated to **v0.7.4**; document **Helm SDK** / **`run.execution: native`**, **`pvc`** / **`exec`** steps, and link to **kzero-selfhosted** [full-reset-example](https://github.com/hrodrig/kzero-selfhosted/tree/main/run/examples/full-reset-example).
- **ROADMAP:** **0.8.x** band **#35–#41**; current focus shifted from **1.0.0** prep.

### Fixed

- **Docker image build:** include **`configs/`** in build context so embedded sample YAML compiles in CI **`docker-scan`**.

[↑ Back to top](#top)

## [0.7.3] - 2026-06-12

### Added

- **Text log levels:** timestamped lines `YYYY/MM/DD HH:MM:SS: kzero - [DBG|INF|WRN|ERR] - …`; filter with **`--log-level`** (default **`info`**); documented in **SPECIFICATIONS** (Microsoft LogLevel subset).
- **Slack notify attachments:** colored sidebar (blue start, green completed, red error, yellow test), title **`kzero {action}`**, fields (`Cluster`, `Client`, `Time`, `Context`, `User`, `Mode`, `Duration` on success), footer **`kzero vX.Y.Z`** from build metadata; **`kube_context`** in generic webhook JSON payloads.
- **`KZERO_NOTIFY_*` env binding** for all notify channel keys (Slack, Discord, Teams, PagerDuty, webhook).
- **`notify.AppVersion`** ldflags in Makefile, Dockerfile, and GoReleaser for footer/version stamping.

### Changed

- **Helm SDK OCI:** registry login before chart pull; improved credential resolution for private OCI charts.

[↑ Back to top](#top)

## [0.7.2] - 2026-06-10

### Added

- **Helm SDK (#25):** when **`run.execution`** is **`native`** or **`auto`**, **`release.*`** steps use **`helm.sh/helm/v3`** for uninstall (down) and **`upgrade --install`** (up) from **`<helm.workspace>/<release>.yaml`** or step **`chart`** / **`version`** overrides — no host **`helm`** binary or **`.sh`** install script on the SDK path.
- **`pvc` step (#24):** compact ref **`pvc.<namespace>/<claim>`** deletes a named PersistentVolumeClaim via the Kubernetes API (`DeletePropagationBackground`, ignore-not-found); always native regardless of **`run.execution`**.
- **`exec` step (#23):** compact ref **`exec.<namespace>/<pod>`** with required **`container`** and **`command`** runs a command in the pod via **remotecommand**; optional **`stdin`** and per-step **`timeout`**; always native regardless of **`run.execution`**.
- **Infra probe (native #26):** reference Redis probe for **`run.execution: native`** using Helm SDK chart manifest (**`probe-redis.yaml`**) instead of **`.sh`** — see [docs/examples/infra-probe/](docs/examples/infra-probe/).
- **`pods_schedulable` verify check (#27):** optional post-up check for pods **Pending** with **`Unschedulable`** scheduling failures (affinity, taints, node selectors) in namespaces from **`pipelines.up`**.
- **`pods_schedulable` infra probe check:** same scheduling sanity for **`infra_probe.pipeline.up`** namespaces.
- **OCI registry login:** **`helm.registries`** with **`host`**, **`username`**, and **`password`** or **`password_env`** — Helm SDK logs in before **`oci://`** chart pulls (**0.7.x #25** follow-up).
- **Release `script:` override (#31):** optional non-flat install script path relative to **`helm.workspace`** (default **`<name>.sh`** unchanged).
- **`custom:` parity (#30):** main custom pipeline scripts receive **`KZERO_PHASE`**, **`KZERO_PIPELINE_STEP_INDEX`**, **`KZERO_STEP_HOOK=main`**, **`KZERO_STEP_CUSTOM`**, and related step metadata (same as per-step hooks).
- Dependency: **`helm.sh/helm/v3`** v3.21.x; **`k8s.io/*`** client modules aligned to **v0.35.1** for Helm SDK compatibility.

### Changed

- **0.7.x band close** on **`develop`**: bundles PR3–PR7 (**Helm SDK**, **`pvc`**, **`exec`**, probe native, scheduling, OCI auth, helm path ergonomics, custom env parity). **`#29`** (`job`/`cronjob`) remains open on the roadmap.

[↑ Back to top](#top)

## [0.7.1] - 2026-06-10

### Added

- **In-cluster auth:** when **`run.kubeconfig`** is empty, **`LoadRESTConfig`** tries default kubeconfig discovery, then **`rest.InClusterConfig()`** (Pod service account). **`Kubernetes target:`** shows an **`in-cluster`** audit block; pipeline step namespaces still come from compact refs.
- **Secret redaction (#17):** `internal/redact` scrubs bearer tokens, webhook URLs, and common `*_TOKEN` / `*_KEY` env patterns in engine logs, notify error payloads, and subprocess output.
- **`run.no_env_passthrough`** and **`--no-env-passthrough`** on pipeline commands — hooks and kubectl subprocesses receive only **`KZERO_*`**, optional **`KUBECONFIG`**, and correlation fields.

[↑ Back to top](#top)

## [0.7.0] - 2026-06-10

### Added

- **Supply chain (GoReleaser):** **Cosign** keyless signing for **`checksums.txt`** and **`ghcr.io/hrodrig/kzero`** images; **SPDX** and **CycloneDX** SBOMs per release (Syft, source catalog). Release workflow installs **cosign** and **syft** and grants **`id-token: write`** for OIDC signing (same pattern as [groot](https://github.com/hrodrig/groot)).

[↑ Back to top](#top)

## [0.6.2] - 2026-06-10

### Changed

- **Product vs operator split:** operator deployment docs (cron/CI, reference hook scripts, infra-probe assets) moved to **[kzero-selfhosted](https://github.com/hrodrig/kzero-selfhosted)**; stubs and links remain in this repo. README adds **Operator deployment** table; new **[AGENTS.md](AGENTS.md)** documents scope (same pattern as pgwd / pgwd-selfhosted).

[↑ Back to top](#top)

## [0.6.1] - 2026-06-07

### Added

- **`contrib/man/man1/kzero.1`**: manual page for BSD ports, Linux packages, release tarballs, and **`man kzero`** after install.
- **Homebrew cask** published to **[hrodrig/homebrew-kzero](https://github.com/hrodrig/homebrew-kzero)** on release (`brew install hrodrig/kzero/kzero`); requires **`HOMEBREW_TAP_TOKEN`** in CI (same pattern as pgwd).

### Changed

- Release **archives** and **`.deb`/`.rpm`** include **`share/man/man1/kzero.1`** (packages install **`/usr/share/man/man1/kzero.1.gz`**).
- FreeBSD and OpenBSD port skeletons install the man page from distfiles.

[↑ Back to top](#top)

## [0.6.0] - 2026-06-03

### Added

- **Preflight** (**0.6.x #19**): live **`down`** / **`up`** / **`reset`** verify Kubernetes API reachability before phase hooks; dry-run plan line; **`analyze`** stderr warning when preflight would fail.
- **Helm workspace contract** (**0.6.x #22bis**): SPEC documents flat **`<helm.workspace>/<release>.sh`**, env vars, and operator responsibilities before **0.7.x** Helm SDK.
- **`kzero probe`** / **`infra_probe`** (**0.6.x #22**): declarative mini-pipeline (up → checks → down); optional gate before **`down`** / **`reset`** in live mode; checks **`pvc_bound`**, **`release_ready`**; result cache via **`cache_ttl`** and **`run.probe_cache_dir`**.
- **Docs:** [docs/examples/infra-probe.md](docs/examples/infra-probe.md) — probe goals (registry, creds, volumes), gate, cache; anonymous Redis reference under [docs/examples/infra-probe/](docs/examples/infra-probe/) (operator may use it or supply any chart).
- **`kzero verify`** (**0.6.x #21**): post-up readiness checks (`workloads_ready`, `nodes_ready`); text/JSON report; **`run.verify`** auto-runs after successful **`up`** / **`reset`** in live mode.
- **`--log-format text|json`** (**0.6.x #16**): structured JSON lines for engine events (`live`, `dry-run`, `retry`) and command summary; text mode preserves legacy `[live]` / `[dry-run]` lines.
- **Operator audit** (**0.6.x #20**): **`Kubernetes target:`** prints **`os_user`** / **`os_uid`**; hooks and subprocesses receive **`KZERO_OS_USER`** / **`KZERO_OS_UID`**.
- **Multi-channel `notify`** (**0.6.x #18**): **`slack`**, **`discord`**, **`teams`**, **`pagerduty`** (Events API v2), and generic **`webhook`**; events **`pipeline.start`**, **`pipeline.success`**, **`pipeline.error`** in **`live`** mode.
- **`kzero notify test`**: POST to enabled channels without running a pipeline; optional **`--event`** for payload previews.
- **Docs:** [docs/examples/notifications.md](docs/examples/notifications.md) — channel setup, env overrides, test-then-live workflow.

### Changed

- **`notify.*`**: no longer emits deferred-feature warnings when enabled.
- **0.6 plan:** internal merge order notify → slog → verify → infra probe; Helm workspace SPEC (**#22bis**) before **0.7.x** Helm SDK.
- **`make clean`**: removes **`coverage.out`** (artifact stays gitignored).
- **Ports:** sync FreeBSD and OpenBSD port Makefiles to **0.6.0**.

[↑ Back to top](#top)

## [0.5.7] - 2026-06-05

### Added

- **Subprocess error taxonomy** (**0.5.x #15**, band closed): `WrapSubprocess` classifies kubectl/helm/hook failures by exit code and stderr patterns; stable sentinels **`ErrNotFound`**, **`ErrForbidden`**, **`ErrTransient`** for `errors.Is` and per-step retry.

### Changed

- **Shell path** (scale, rollout wait, helm uninstall, release scripts, hooks) returns classified errors instead of raw `exec` messages.

[↑ Back to top](#top)

## [0.5.6] - 2026-06-05

### Changed

- **CLI:** `down`, `up`, and `reset` share `buildPipelineCmd` (less duplication).
- **Engine:** document `LiveRunner` workload cache thread-safety (one runner per invocation, sequential steps).

### Added

- **Tests:** raise `internal/cli`, `internal/cluster`, and `internal/engine` coverage above 80%; total statement coverage **84%**.
- **Ports:** sync FreeBSD and OpenBSD port Makefiles to **0.5.6**.

[↑ Back to top](#top)

## [0.5.5] - 2026-06-05

### Added

- **`make release-check`** now runs **`cover-check`** (minimum statement coverage gate, default 80%).
- **CLI integration test** `TestClientID_e2eAnalyzeAndDownDryRun`: `client.id` on `analyze` stdout and `client_id=` in `down` dry-run logs.
- **`[live]`** structured action lines (scale, rollout wait, Helm uninstall, release scripts, hooks) for operator visibility.
- **`client.id` audit:** **`client_id:`** in the **`Kubernetes target:`** block (once per command); **`[dry-run]`** / **`[retry]`** lines include **`client_id=`**; **`KZERO_CLIENT_ID`** in hook/script environments.
- **`Kubernetes target:`** includes **`started_at:`** (RFC3339) on pipeline commands (`target`, `down`, `up`, `reset`).
- **Docs:** [docs/examples/automation-and-pipelines.md](docs/examples/automation-and-pipelines.md) — CI/cron, live mode, auto-confirm for YES-gated wrappers.
- **Docs:** [docs/examples/waiting-between-pipeline-steps.md](docs/examples/waiting-between-pipeline-steps.md) — Helm `--wait`, `post` on `release.*`, `wait_for_ready`, master/slave `pre` hook.
- **Reference hooks:** [wait-helm-release-ready.sh](docs/examples/hooks/wait-helm-release-ready.sh), [wait-master-ready.sh](docs/examples/hooks/wait-master-ready.sh).

### Fixed

- **`KZERO_RELEASE_NAME`** / **`KZERO_RELEASE_NAMESPACE`** on per-step `pre`/`post` hooks for `release.*` steps.
- **[wait-helm-release-ready.sh](docs/examples/hooks/wait-helm-release-ready.sh):** use `kubectl rollout status` / `kubectl wait` (`helm status` has no `--wait`).
- **Docs:** CHANGELOG compare links for 0.5.2–0.5.4; SPEC `release` down documents `helm uninstall` (0.5.4 behavior).

[↑ Back to top](#top)

## [0.5.4] - 2026-06-04

### Added

- **`client.id` propagation:** when set, engine log lines (`[dry-run]`, `[retry]`, native dry-run) include a **`client_id=`** field; hook, custom, and release scripts receive **`KZERO_CLIENT_ID`** in their environment. Override via **`KZERO_CLIENT_ID`** on config load. Roadmap **#14** done.
- **Docs:** [docs/examples/pipeline-order-and-integrity.md](docs/examples/pipeline-order-and-integrity.md) and reference hook [docs/examples/hooks/wait-deployment-scale-down.sh](docs/examples/hooks/wait-deployment-scale-down.sh); README and SPEC clarify sequential `down` order vs pod termination; sample profile includes `deployment.app/consumer` → `producer` example.

### Changed

- **`release.*` on `down`:** live mode runs **`helm uninstall <release> -n <namespace> --wait --ignore-not-found`** instead of executing `<helm.workspace>/<release>.sh`. **`up`** still runs the install script. `kzero analyze` shows `helm uninstall` in the down plan.

[↑ Back to top](#top)

## [0.5.3] - 2026-06-04

### Removed

- **`run.worker_concurrency`** removed from the configuration contract. The engine always runs pipeline steps **sequentially** in YAML order. Legacy YAML keys are ignored; CLI warnings for `worker_concurrency` are dropped. Roadmap item **0.5.x #13** (pipeline parallelism) is **closed** as out of scope.

[↑ Back to top](#top)

## [0.5.2] - 2026-06-04

### Added

- **Per-step retry in live mode**: `retry.attempts` and `retry.delay` are honored for each pipeline step (pre + main + post). Transient failures (API timeout/conflict/429/503, rollout deadlines, common connection errors) retry with backoff **`delay × 2^(n−1)`** (max **2m**). Non-retriable: `NotFound`, `Forbidden`, `context.Canceled`. **`dry-run`** unchanged (no retries). Logs `[retry] pipeline …` before each wait.

[↑ Back to top](#top)

## [0.5.1] - 2026-06-04

Pilot polish after **0.5.0**: stronger dry-run on the native path and configurable timing-line colors.

### Added

- **Server-side dry-run for native scale**: with `run.mode: dry-run` and `run.execution: native` or `auto`, `deployment` / `statefulset` steps call the API with `DryRun=All` (validates RBAC and object state without persisting replica changes). Shell execution and `release` / `custom` steps remain plan-only.
- **Colored elapsed time** on command summary lines: green when the command succeeds, yellow when it fails. Controlled by **`run.color`** in YAML (`auto`, `always`, `never`; default `auto`), overridable with **`KZERO_RUN_COLOR`** / legacy **`KZERO_COLOR`** when `auto`, plus **`NO_COLOR`** and **`FORCE_COLOR`**. Summary is written to **stderr** so `kzero down | tee log` still shows colors on the terminal when `run.color: always`.

[↑ Back to top](#top)

## [0.5.0] - 2026-06-04

First **pilot-ready** operator release: safe cluster identification, env overrides, and run timing for live Helm/script pipelines.

### Added

- **`Kubernetes target:`** block on **`analyze`**, **`down`**, **`up`**, and **`reset`**: prints resolved **context**, **cluster**, **namespace**, **api_server**, and **kubeconfig** path before any pipeline work (avoids hitting the wrong environment).
- **`kzero target`**: print only the Kubernetes target block for a config file.
- **Elapsed time** on every command: final line `kzero <command> finished in …` or `failed after …`.
- **`KZERO_*` env overrides** for `run.mode`, `run.kubeconfig`, and related keys now apply on config load (`BindEnv`).

[↑ Back to top](#top)

## [0.4.1] - 2026-06-04

### Added

- **`kzero analyze` cluster validation**: when kubeconfig loads, **Get** checks for each unique `deployment` / `statefulset` ref; **FAIL** lines and non-zero exit if missing or not scalable; **stderr** skip note when the API client cannot be built.

[↑ Back to top](#top)

## [0.4.0] - 2026-06-04

### Added

- **`run.execution`**: `shell` (default), `native` (client-go), or `auto` (native with shell fallback) for `deployment` / `statefulset` steps in live mode.
- **`internal/executor`**: `Shell` and `Native` workloads; typed API error sentinels; fake-clientset tests.

### Changed

- **Docs:** [docs/SPECIFICATIONS.md](docs/SPECIFICATIONS.md) documents workload execution backend; [docs/ROADMAP.md](docs/ROADMAP.md) marks 0.4.x items 5–9 shipped in **0.4.0**.
- **Dependencies:** `k8s.io/client-go` and `k8s.io/api` for native execution; `golang.org/x/net` v0.55.0 (govulncheck clean with client-go).

[↑ Back to top](#top)

## [0.2.3] - 2026-06-04

### Added

- **CLI warnings** (stderr) after successful config load when **`run.worker_concurrency` > 1**, **`retry.attempts` > 1**, or **`notify.slack.enabled` / `notify.discord.enabled`** is true — those fields are accepted by the schema but not yet implemented by the v1 engine (`analyze`, `down`, `up`, `reset`).
- **`kzero analyze`**: prints normalized **`[down]`** / **`[up]`** step lists (with optional script paths, hooks, and scale options), phase hooks, run metadata, and a **Deferred** summary on stdout for schema fields not yet honored by the engine.

### Changed

- **Docs:** [docs/SPECIFICATIONS.md](docs/SPECIFICATIONS.md) and [README.md](README.md) describe the **`kzero analyze`** stdout/stderr contract.
- **Roadmap:** strategic priority for **client-go** / native executor (**0.4.x**); **0.3.x** operator-honesty band complete.
- **Go toolchain:** `go.mod` and build images require **Go 1.26.4+** (stdlib).

### Security

- Bump minimum Go version to **1.26.4** to address [GO-2026-5037](https://pkg.go.dev/vuln/GO-2026-5037) (`crypto/x509` hostname parsing) reported by `govulncheck` on Go 1.26.3.

[↑ Back to top](#top)

## [0.2.2] - 2026-05-13

### Added

- **`docs/ROADMAP.md`**: in-repo prioritized roadmap (semver bands **0.3.x**–**1.0.0 (future)**) plus **Shipped** for **0.2.0** / **0.2.1**; linked from **README** and **docs/README**.

### Changed

- **`docs/ROADMAP.md`**: rename milestone headings from fictional `v1.0.x` / `v2.0` style labels to **0.3.x**–**1.0.0 (future)** bands aligned with public releases starting at **0.2.0**.

### Fixed

- **`CHANGELOG.md`**: restore the **`[0.2.1]`** section (Removed / Changed) that had been folded under **`[Unreleased]`** by mistake, so published **0.2.1** release notes match the tagged release again.

[↑ Back to top](#top)

## [0.2.1] - 2026-05-13

### Removed

- `daemonset.<namespace>/<name>` step kind in `pipelines.down` / `pipelines.up`. The v1 engine ran `kubectl scale daemonset/...`, which the Kubernetes API server rejects because DaemonSet has no `/scale` subresource (`Error from server (NotFound)`). Configs that reference `daemonset.*` now fail at parse time. **Migration:** replace those steps with a `custom: ./hooks/<name>.sh` step that runs `kubectl patch daemonset ... --type=strategic -p '{"spec":{"template":{"spec":{"nodeSelector":{"kzero.io/disabled":"true"}}}}}'` to drain the pods (and a matching script on `up` that removes the nodeSelector key). See `docs/SPECIFICATIONS.md` → *Supported workload kinds*.

### Changed

- `pipelines.{down,up}` reject unsupported step kinds at config load time via an explicit allow-list (`deployment`, `statefulset`, `release`). Previously, refs such as `cronjob.<ns>/<name>`, `job.<ns>/<name>`, or `service.<ns>/<name>` passed validation and failed only later in live mode with `unsupported pipeline resource type`. `kzero analyze` now surfaces the problem before any cluster mutation.

[↑ Back to top](#top)

## [0.2.0] - 2026-05-13

### Added

- **GNUmakefile** (pgwd-style): `help`, `build`, `build-all`, `install`, `clean`, `test`, `cover`, `lint` (includes **gocyclo** ≤14), `tools`, `security` (govulncheck), `docker-build`, `docker-scan`, **`release-check`**, **`release`**, **`snapshot`**.
- **GoReleaser** (`.goreleaser.yaml`), **Dockerfile** / **Dockerfile.release**, **GitHub Actions**: `ci.yml`, `security.yml`, `release.yml`.
- **`SECURITY.md`**, **`CONTRIBUTING.md`**, **`tools/scan.sh`**, **`codecov.yml`**, **`kzero version`** command.
- **Linux packages**: GoReleaser **nfpm** `.deb` / `.rpm` (plus existing **`archives`** `tar.gz` / `zip`), **`contrib/deb/`** maintainer scripts, **`contrib/README.md`**.

### Changed

- **Makefile** is a FreeBSD-friendly stub that forwards to **gmake** / **GNUmakefile** (same pattern as pgwd).

[↑ Back to top](#top)

[Unreleased]: https://github.com/hrodrig/kzero/compare/v1.1.7...HEAD
[1.1.7]: https://github.com/hrodrig/kzero/compare/v1.1.6...v1.1.7
[1.1.6]: https://github.com/hrodrig/kzero/compare/v1.1.5...v1.1.6
[1.1.5]: https://github.com/hrodrig/kzero/compare/v1.1.4...v1.1.5
[1.1.4]: https://github.com/hrodrig/kzero/compare/v1.1.3...v1.1.4
[1.1.3]: https://github.com/hrodrig/kzero/compare/v1.1.2...v1.1.3
[1.1.2]: https://github.com/hrodrig/kzero/compare/v1.1.1...v1.1.2
[1.1.1]: https://github.com/hrodrig/kzero/compare/v1.1.0...v1.1.1
[1.1.0]: https://github.com/hrodrig/kzero/compare/v1.0.2...v1.1.0
[1.0.2]: https://github.com/hrodrig/kzero/compare/v1.0.1...v1.0.2
[1.0.1]: https://github.com/hrodrig/kzero/compare/v1.0.0...v1.0.1
[1.0.0]: https://github.com/hrodrig/kzero/compare/v0.9.2...v1.0.0
[0.9.2]: https://github.com/hrodrig/kzero/compare/v0.9.1...v0.9.2
[0.9.1]: https://github.com/hrodrig/kzero/compare/v0.9.0...v0.9.1
[0.9.0]: https://github.com/hrodrig/kzero/compare/v0.8.1...v0.9.0
[0.8.1]: https://github.com/hrodrig/kzero/compare/v0.8.0...v0.8.1
[0.8.0]: https://github.com/hrodrig/kzero/compare/v0.7.4...v0.8.0
[0.7.4]: https://github.com/hrodrig/kzero/compare/v0.7.3...v0.7.4
[0.7.3]: https://github.com/hrodrig/kzero/compare/v0.7.2...v0.7.3
[0.7.2]: https://github.com/hrodrig/kzero/compare/v0.7.1...v0.7.2
[0.7.1]: https://github.com/hrodrig/kzero/compare/v0.7.0...v0.7.1
[0.7.0]: https://github.com/hrodrig/kzero/compare/v0.6.2...v0.7.0
[0.6.2]: https://github.com/hrodrig/kzero/compare/v0.6.1...v0.6.2
[0.6.1]: https://github.com/hrodrig/kzero/compare/v0.6.0...v0.6.1
[0.6.0]: https://github.com/hrodrig/kzero/compare/v0.5.7...v0.6.0
[0.5.7]: https://github.com/hrodrig/kzero/compare/v0.5.6...v0.5.7
[0.5.6]: https://github.com/hrodrig/kzero/compare/v0.5.5...v0.5.6
[0.5.5]: https://github.com/hrodrig/kzero/compare/v0.5.4...v0.5.5
[0.5.4]: https://github.com/hrodrig/kzero/compare/v0.5.3...v0.5.4
[0.5.3]: https://github.com/hrodrig/kzero/compare/v0.5.2...v0.5.3
[0.5.2]: https://github.com/hrodrig/kzero/compare/v0.5.1...v0.5.2
[0.5.1]: https://github.com/hrodrig/kzero/compare/v0.5.0...v0.5.1
[0.5.0]: https://github.com/hrodrig/kzero/compare/v0.4.1...v0.5.0
[0.4.1]: https://github.com/hrodrig/kzero/compare/v0.4.0...v0.4.1
[0.4.0]: https://github.com/hrodrig/kzero/compare/v0.2.3...v0.4.0
[0.2.3]: https://github.com/hrodrig/kzero/compare/v0.2.2...v0.2.3
[0.2.2]: https://github.com/hrodrig/kzero/releases/tag/v0.2.2
[0.2.1]: https://github.com/hrodrig/kzero/releases/tag/v0.2.1
[0.2.0]: https://github.com/hrodrig/kzero/releases/tag/v0.2.0
