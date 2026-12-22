# First reader (Sonnet) of the variant with the first steps first (uellue-bot/devvm#67, why-f 8a0e2ef)

Derived by an agent, 2026-12-22; not a source. The sub-agent's final report, word for word; not reviewed by a person.

**Opening (lines 1-33), from that text alone**

1. What it is: a command-line tool that gives each git checkout its own Linux machine, as a VM or a container. The checkout and Claude Code live in it. The agent can do what it likes inside, and my other files and keys stay out of reach.
2. For me? Yes. Lines 10-12 describe me: I work with a coding agent on Linux, I'm uneasy about what it can reach, and I don't want to become a virtualisation expert first. The words "uneasy" and "keys stay out of reach" gave it away.
3. Without it: I'd keep running the agent as my user and rely on its permission prompts. Or I'd try to build an isolated setup by hand, which I wouldn't know how to do.
4. Next step: jump to "The first steps follow" (line 31), meaning "A first machine".

Try it today after the opening? Yes. The problem is mine, and the three bullets promise little work (`devvm create`, `ssh`, `destroy`; no config files).

**Read to the end of "A first machine" (lines 35-204)**

(a) Sentences I did not understand (6):
- L63-66: the Ubuntu 22.04 sentences. I don't know which release I'm on or what "the line goes without it" means.
- L81-83: the PATH sentence. I don't know whether it applies to me.
- L104-105: "Type `n`... `[Y/n]`". This is the point where a wrong answer sends me to the wrong kind of machine.
- L107-111: the "agent machine" paragraph, and the `--no-agent` flag. It reads as a branch I might have fallen into.
- L148-151: the Ubuntu 24.04 snapshot workaround.
- L189-193: what reset covers in "the git repositories in the VM user's home".

(b) Terms used without an explanation I could follow (9):
- L39: "x86_64".
- L47: KVM. It's explained, but I can't tell what a missing `/dev/kvm` means for me.
- L58: "group", and why I need one.
- L71: "rootless".
- L82: "PATH".
- L99: "images and disks".
- L129: "snapshot". It's defined, but "clean" is only explained in passing.
- L138: "baseline".
- L203: "`DEVVM_IMAGE`", a setting I've never been told how to set.

(c) Commands shown without what they do for me (4):
- L43: `ls ~/.ssh/id_*.pub`. I'm not told what a good or bad result looks like.
- L51: `ls /dev/kvm`. The same problem.
- L87: `groups`. I'm told what to look for, but not what to do if it's missing.
- L88: `devvm version`. It's shown without a stated purpose.

(d) Places where I would not know what to type or answer (7):
- L46: whether to run `ssh-keygen`, and what to answer to its passphrase prompts. Nothing is said about them.
- L54-59: which of the two systems I'm on (Debian 13 or Ubuntu 22.04/24.04), and what to do on any other system.
- L69-71: which branch to take if KVM or the group is missing. It points to a later section.
- L99-101: the setup folder prompt, if setup stops and prints a `sudo` line.
- L104: the `Y/n` default.
- L116-121: where my "checkout" is. The example is `~/src/myproject`.
- L126-128: the size prompt in `create` ("Enter keeps a value, a number changes it"), where I don't know what to pick.

I'd stop reading at the Ubuntu 22.04/24.04 passages (L63-66, L148-151). Those are branches for specific releases, and I don't know whether they apply to me. The agent-machine paragraph (L107-111) is a second stopping point.

Try it today after the first steps? Probably yes, but only if I'm on Debian 13 or Ubuntu with KVM. Eight numbered steps feel doable. I'd hesitate at the release-specific warnings. I'd also still be unsure whether an agent really can't reach my keys; that is the very thing I'm worried about.

Headings after "A first machine": "Which machine when" (L256) may be needed if KVM or the libvirt group is missing, because L71 points there. "What it does not protect" (L361) looks necessary before trusting it. The rest (Everyday commands, Updating, Developing devvm, Licence) is not needed to start.
