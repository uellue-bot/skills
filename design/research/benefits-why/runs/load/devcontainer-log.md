# Log: lt-devcontainer, a real run (not on paper)

Run 2026-12-18, 11:50:48 to 11:54:39 UTC of commands; reading docs in between, about 15 minutes of work in all.
Baseline at start (`docker ps -a`, `docker images`, `docker volume ls`, `docker network ls`): no containers; images `localhost/devvm-debian-13`, `ubuntu:24.04`; no volumes; default networks only. Checkout clean on `main` at 6ece2a1. I am `dev`, groups include `docker`, `sudo`. No `sudo` used in this run.

Q1 = will they know what to do? Q2 = will they know it worked? Events: D decision without default, C concept, L lookup, V value to carry, H hidden dependency, F step without feedback, R recovery, I irreversible, O others in reach; (x) = extraneous, (i) = intrinsic.

## S1 Find how to start
- Source: at hand. `devcontainer --help`: "devcontainer up  Create and run dev container", "devcontainer exec <cmd> [args..]  Execute a command on a running dev container". Then `devcontainer up --help`: "--workspace-folder  Workspace folder path. The devcontainer.json will be looked up relative to this path."
- Commands: `devcontainer --help`, `devcontainer up --help`.
- Result: no command to list, stop, remove or open a shell. The help assumes a devcontainer.json, which the project lacks.
- Q1 yes (`up`), but not with what. Q2 yes.
- Events: none.

## S2 Find out how to write a devcontainer.json
- Source: product docs, searched. containers.dev landing page: no getting-started, only links. /overview: "The open-source CLI reference implementation can either be used directly or integrated into product experience"; no example. /supporting: "It is in development in the devcontainers/cli repo." The CLI README (github.com/devcontainers/cli) has "Try out the CLI": "devcontainer up --workspace-folder <path-to-vscode-remote-try-rust>" and "devcontainer exec --workspace-folder <path-to-vscode-remote-try-rust> cargo run"; its status list says "[ ] `devcontainer stop` - Stops containers" and "[ ] `devcontainer down` - Stops and deletes containers", that is, not implemented.
- Q1 no: three pages before a usable example, and that example uses a sample repository that already has a config. Q2 yes.
- Events: L(x) product docs (CLI README, reached from containers.dev/supporting).

## S3 Create a config from a template
- Source: product help + docs. `devcontainer templates apply --help`: "-t, --template-id  Reference to a Template in a supported OCI registry [required]". containers.dev/templates: "This table contains all official and community-supported Dev Container Templates" (about 250 rows); row "Debian | ghcr.io/devcontainers/templates/debian".
- Command: `devcontainer templates apply -t ghcr.io/devcontainers/templates/debian` (in myproject).
- Result: wrote `.devcontainer/devcontainer.json` (image `mcr.microsoft.com/devcontainers/base:trixie`) and also, unasked, `.github/dependabot.yml` into the checkout. Output: `{"files":["./.devcontainer/devcontainer.json","./.github/dependabot.yml"]}`.
- Q1 no: which of ~250 templates; "OCI registry" unexplained. Q2 yes (file list printed).
- Events: L(x) product docs (templates page); C(x) "template reference in an OCI registry"; D(i) which base system (Debian/Ubuntu/Universal/...), nothing proposes one.

## S4 Add Claude Code and Docker to the config
- Source: product docs, searched. containers.dev/features, "referencing ... can be done in the "features" section of a devcontainer.json". Rows: "Docker (Docker-in-Docker) | Dev Container Spec Maintainers | ghcr.io/devcontainers/features/docker-in-docker:4" and "Docker (docker-outside-of-docker) | Dev Container Spec Maintainers | ghcr.io/devcontainers/features/docker-outside-of-docker:1". For Claude Code: 12 community rows, none by Anthropic or the spec maintainers; picked "claude-code | devcontainers-extra | ghcr.io/devcontainers-extra/features/claude-code:2"; its README example says ":1", the table ":2". docker-in-docker README: "dockerDashComposeVersion ... latest"; says nothing about privileged mode.
- Edit of devcontainer.json (editor): name `lt-devcontainer`, a comma after "image" (the template's commented lines need one), `"features": {"ghcr.io/devcontainers/features/docker-in-docker:4": {}, "ghcr.io/devcontainers-extra/features/claude-code:2": {}}`.
- Q1 no: three choices with no default. Q2 no until `up`.
- Events: L(x) product docs (features list + two feature READMEs); D(x) which Claude Code feature, from unknown maintainers; D(x) docker-in-docker or docker-outside-of-docker; D(x) feature version :1 or :2; C(x) docker-in-docker vs outside-of-docker (the latter hands the host's Docker to the container, which defeats the isolation the profile wants; nothing on the page says so); C(x) privileged container (the docker-in-docker feature makes the container `--privileged`; only visible in the `docker run` line of the `up` log, S6).

## S5 First `up`
- Source: CLI README "devcontainer up --workspace-folder <path>".
- Command: `devcontainer up --workspace-folder .` (26 s).
- Result: rc=1. "(!) The 'moby' option is not supported on debian 'trixie' ... To continue, either set the feature option '"moby": false' or use a different base image."
- Q1 yes. Q2 yes (error), the error names the fix.
- Events: R(x) build failure; H(x) the template's base image (trixie) and the feature's default `moby: true` do not go together, nothing links them.

## S6 Fix and `up` again
- Source: the error message at hand.
- Edit: `"docker-in-docker:4": { "moby": false }`. Command: `devcontainer up --workspace-folder .` (21 s).
- Result: `{"outcome":"success","containerId":"90bb1f4d...","remoteUser":"vscode","remoteWorkspaceFolder":"/workspaces/myproject"}`. Log shows `docker run ... --mount type=volume,src=dind-var-lib-docker-0uurtm...` and `--privileged`. Created: images `vsc-myproject-26efa6c5...-features` and `...-features-uid` (2.0 and 2.3 GB), volumes `dind-var-lib-docker-0uurtm...`, `dind-var-lib-containerd-0uurtm...`, build cache, `/tmp/devcontainercli-dev/`. None carries my prefix; the container gets a random name (`unruffled_almeida`).
- Q1 yes. Q2 yes (success JSON).
- Events: none counted here (the privileged flag is counted in S4).

## S7 Get a shell, check (a) to (d)
- Source: CLI README "devcontainer exec --workspace-folder <path> cargo run"; `bash` as the command is my inference from "Execute a command".
- Commands: `devcontainer exec --workspace-folder . bash`; inside: `whoami` (vscode), `pwd` (/workspaces/myproject), `git status` (works; shows the two new untracked files), `claude --version` (2.1.352 (Claude Code)), `docker compose version` (Docker Compose version v5.8.1), `echo hello-from-container > lt-devcontainer-probe.txt`, `exit`. On the host: the file is there, owner dev.
- Q1 mostly yes. Q2 yes.
- Events: none. (a), (b), (c), (d) reached.

## S8 From the host, find what runs that is mine
- Source: outside (Docker docs; `devcontainer` has no list command, README lists none).
- Commands: `docker ps -a`, then `docker ps -a --filter "label=devcontainer.local_folder=<my path>"` (label seen in the `up` log's `docker run` line).
- Result: one container, `90bb1f4d0da5 unruffled_almeida`, image `vsc-myproject-<hash>-features-uid`. `docker ps` lists all containers of the host's Docker; a colleague's project also named myproject would give the same image prefix. Mine is told apart only by the label with my path.
- Q1 no. Q2 yes.
- Events: L(x) outside (docker ps, label filter); C(x) labels/filters; O(x) all users' containers of the shared Docker daemon listed and in reach; V(x) container id, needed in S9 and S12.

## S9 Stop it
- Ownership: label devcontainer.local_folder = my checkout's path.
- Source: outside (Docker docs; README: "[ ] devcontainer stop").
- Command: `docker stop 90bb1f4d0da5`. Result: "Exited (0)".
- Events: L(x) outside (docker stop); O(x) docker stop works on anyone's container.

## S10 Start again and get back in
- Source: CLI README "devcontainer up - Spins up containers"; tried it.
- Commands: `devcontainer up --workspace-folder .` (0.6 s, log "docker start 90bb1f4d..."), `devcontainer exec --workspace-folder . bash`; `claude --version`, `docker compose version`, `git status --short` all work; `exit`.
- Events: none.

## S11 Remove everything I made
- Ownership: container by label (S8); images `vsc-myproject-26efa6c5...` are the container's image and its parent, created 11:53 today, absent from baseline; volumes `dind-...-0uurtm...` are the container's mounts (`docker inspect 90bb1f4d0da5`), absent from baseline; build-cache entries all created 11:52:35 to 11:53:35, the window of my two builds, with devcontainer-specific descriptions ("dev_containers_feature_content_source", "pulled from mcr.microsoft.com/devcontainers/base:trixie"); `/tmp/devcontainercli-dev` created 11:52:33 with my first CLI call, its two subfolders match my two builds; `.devcontainer/` and `.github/dependabot.yml` untracked, written by S3.
- Source: outside (Docker docs; README: "[ ] devcontainer down"). Nothing tells what `up` created; I found it from the `up` log and `docker inspect`.
- Commands: `docker rm -f 90bb1f4d0da5`; `docker rmi vsc-myproject-...-features-uid vsc-myproject-...-features`; `docker volume rm dind-var-lib-docker-0uurtm... dind-var-lib-containerd-0uurtm...`; `rm -rf .devcontainer .github/dependabot.yml`; `docker buildx du --verbose`; `docker buildx prune -f --filter id=<id>` for each of 28 entries, repeated in rounds because a parent cannot go while a child remains (first round left 16, exit 2); `rm -rf /tmp/devcontainercli-dev`.
- Q1 no: what to remove is nowhere listed. Q2 partly (prune leaves entries silently).
- Events: L(x) outside (docker rm/rmi/volume rm); L(x) outside (buildx du/prune by id); V(x) image names; V(x) volume names; C(x) named volumes and build cache made on the user's behalf; R(x) prune left 16 entries; I(i) removal of container, images, volumes; I(x) build-cache prune on a shared builder, where a wrong filter wipes others' cache; O(x) build cache and /tmp/devcontainercli-dev are shared per Docker daemon / per user name, with no owner mark, told apart only by time.

## S12 Final check
- `docker ps -a`, `docker images -a`, `docker volume ls`, `docker network ls`: same as baseline. `git status`: clean, 6ece2a1. `/tmp/devcontainer*`, `~/.devcontainer*`, `~/.cache/devcontainer*`: none. `docker buildx du --verbose`: no entry created 2026-12-18.
