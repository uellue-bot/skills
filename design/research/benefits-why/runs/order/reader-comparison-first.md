# First reader (Sonnet) of the full run's README, comparison before the first steps (uellue-bot/devvm#66, why-e 0d140a9)

Derived by an agent, 2026-12-22; not a source. The sub-agent's final report, word for word; not reviewed by a person.

**Opening (lines 1-32), from that text alone**

1. devvm gives each git checkout its own Linux machine, which is a VM or a container. The agent works freely inside it, and my other files and keys stay outside. (lines 3-8)
2. Yes, it is for me. I know it from "work with a coding agent on a Linux workstation, are uneasy about what it can reach there, and do not want to become experts in virtualisation" (10-12), and from line 14-16, which describes my current setup.
3. Today I would keep running the agent as myself and rely on its permission prompts. (14-16)
4. Next step: the link "A first machine" (31).

**Try today after the opening?** Yes. It names my worry, promises no expertise is needed, and lists three short commands (26-27).

**After the first steps?** Probably yes, but with hesitation. Steps 1-3 are fine. Step 4 has a prompt I can't judge, and the setup step has a trap.

**List A: sentences I did not understand (7)**
- 108-110: the Ubuntu 22.04 sentence. It doesn't say what I should do.
- 113-115: the Podman "rootless" alternative. I can't tell whether I need it.
- 125-127: "on Debian and Ubuntu a login puts `~/.local/bin` on your PATH when the folder exists", and "what to add elsewhere".
- 147-152: the agent-machine question. "Answer n", but "on a first run, Enter means yes", and then `--no-agent`.
- 186-189: Ubuntu 24.04 cannot snapshot a running VM.
- 203-204: the snapshot "dev", and the 24.04 detour again.
- 217-219: a git hook written in the VM runs on my workstation. It is alarming and I don't know what to do about it.

**List B: terms without an explanation I could follow (14)**
- checkout (90)
- SSH key and public key (91, 146), including why I need one
- libvirt (102, 106)
- virtiofsd and acl (102)
- x86_64 (91)
- PATH (126)
- image (143)
- snapshot "clean" (168)
- agent machine (148)
- kaizen plugin, Matt Pocock's skills, OpenSpec (199-200)
- terminal screenshots (200)
- upstream (216)
- git hook (217)
- passwordless `sudo` and "may use Docker" (215)

**List C: commands shown without what they do for me (5)**
- `ls /dev/kvm` (96). Only "this file exists" is given, not what a missing file means.
- `groups` (131)
- `cd ~/src/myproject` (160). It is not clear whether this is a path of mine.
- `devvm stop`, `devvm snapshot clean`, `devvm start` (189)
- `devvm snapshot dev` (195-196). Its purpose is only explained afterwards, at 202-204.

**List D: places where I would not know what to type or answer (8)**
- 90-93: I don't know whether I have an ssh key or KVM.
- 99: my distribution may be neither Debian 13 nor Ubuntu.
- 143-145: the folder question. "About 100 GB per VM" conflicts with the 80 GB disk at 167.
- 146: which public key, if I have several or none.
- 147-152: Enter versus `n`.
- 167-170: sizes. I don't know whether 8 cores and 16 GB suit my machine. The text says "a number changes it", but not for which prompt.
- 186-189 and 203: I don't know my Ubuntu version.
- 213: the Claude login inside the VM. It's unclear whether that means a second login.

**Where I would stop:** at step 3 (147-152) or step 4 (167-170), with a glance back at the 22.04 note (108-110). I would be unsure about the "agent machine" answer and the sizes. Steps 1-2 are clear enough to run.

**Still try today?** Yes, but cautiously, because the prompts make me unsure. I would make a note to come back to lines 147-152.

**Headings after "A first machine":** "Which machine when", "What it does not protect" and "Everyday commands". Only "What it does not protect" looks needed before I start. Lines 217-219 already send me there, and it says the shared checkout is writable and the network is open. The rest looks optional.
