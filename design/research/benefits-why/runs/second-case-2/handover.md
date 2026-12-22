# Hand-over: the new README of sparseconverter

Written by an agent (Claude Opus 5.5) on 2026-12-22, branch `readme-benefits-2`; not reviewed by a person. Nothing was pushed or posted. Publishing is the maintainer's act.

## For the maintainer: to confirm first

You could not be reached during the run; your notes (`owner-notes.md`) were used as your words. Open, in this order:

- **1 The why is thin.** Your notes say what the package is for its user (they need not know the bugs and workarounds). Nothing in your own words says how conversion was done before, what went wrong with it, or whom the package is for; the README takes these from the old README and commit messages (`why-derived.md`). Questions, answer any: How did you convert between these formats before this package, and what did a normal day of it look like? When did you first think "this has to change", and what had just happened? What did you not know, or fear to get wrong? Who else is it for, and what should they be able to do ten minutes after finding it? When do you take the CuPy formats, and what would be lost with the CPU ones alone?
- **2 The product statement** (`product-statement.md`): "a Python library that converts arrays between the formats of NumPy, SciPy's sparse module, the `sparse` package (pydata) and, where CuPy is installed, CuPy, with one call, and tells which of these formats an array is in", with your notes as its purpose. Differences to the old README are listed there (dtype conversion is narrower than the old text said; the intermediate formats are fixed; the Known issues were out of date).
- **3 The readers** (`readers.md`), in particular the reader the text was checked against: someone who uses NumPy only and has never used SciPy's sparse module, `sparse` or CuPy (assumed). The first reader in that role found the text clear but said it is not for them. If the README's reader is someone who already holds several array types, say so.
- **4 The frame** (`frame.md`): the changelog moved unchanged to `CHANGELOG.md`; installing, licence and help were added; "Known issues" (Python 3.7, CuPy 8.3) dropped as out of date; "Still TODO" left out except "PyTorch not supported" under Limits.
- **5 Length**: you asked for a short README. The new one has about 790 words against 625 before (of which about 330 were changelog and known issues). The additions are installing, the conversion example, strict mode, the CuPy dtype rule, unsupported formats and tested platforms, most of them asked for by the fact checks. Cut what you think is not needed.
- **6 Other sources** (user reports, support requests) were not read; issues and pull requests were out of bounds for this run.

## Questions about the code (found on the way, not run)

- `src/sparseconverter/__init__.py:208` `raise  # FIXME remove`: the fallback for GCXS raising an error is unreachable (from WIP commit 9f3b483).
- `__init__.py:81-84`: the "requires scipy>=1.8" guard catches `ModuleNotFoundError`; a missing attribute raises `AttributeError`, so the message probably never shows.
- `pyproject.toml:17`: `typing-extensions` is declared but not imported anywhere.
- `pyproject.toml:36`: the `cupy` extra installs the PyPI package `cupy`, while the GPU pipeline installs `cupy-cuda13x`; the command the README shows is not the one tested.
- `for_backend` returns the input itself when it is already in the target format (`__init__.py:363, 1352-1354`); no docstring says so. The README now warns.
- `benchmark_conversions` defaults to all formats including CuPy's (`__init__.py:1429`) and fails without CuPy unless `backends=CPU_BACKENDS` is passed.
- The three CuPy checks run together at the first CuPy conversion (`__init__.py:524-526, 963-964`), while the changelog 0.3.3 says "Perform feature checks lazily": intended?
- `get_converter` with its lenient default returns a pass-through for an unknown pair, but raises `ImportError` for a CuPy pair without CuPy (`__init__.py:969-973`): intended?
- `__init__.py:545` `allowed = BACKENDS` compares a dtype with format names (unreached).
- The "works without CuPy" test is skipped whenever CuPy is installed, so the GPU pipeline does not run it.

## The text

`README.md` at the branch head. Pressure points, and where they are struck:

- The maintainer's point (no need to know the bugs and version differences): first screen, paragraph "Without it ..."; body "The libraries underneath".
- One call for every pair, reshaping, giving back the caller's format: first screen; the example (`for_backend`, `make_like`); body "Shape", "Look-alike types".
- Tested for every pair: first screen; tested platforms under Installing.
- Works without CuPy: first screen ("By default ..."), Installing, Supported formats.
- Choosing the cheapest format, `get_converter`, format sets, self-test: "More". `result_type` was cut for length.
- LiberTEM and `cuda`: Supported formats, Background.
- Not used: that SciPy-to-NumPy conversion gives a plain array rather than `numpy.matrix` (length).

Coverage of the inventory's areas: `outline.md`. Left out on purpose: type literals, `prod`, `chain`, the benchmark notebook, CI details, `result_type`, the GPU/CPU split of CuPy conversions.

## Findings and what became of them

- Argument check (two blind checkers, Opus and Sonnet): 10 doubts, all corrected (`arguments.md`, section "The blind check").
- Session's check of the draft and two blind fact checks (Opus and Sonnet): 14 findings, all applied in the rework; code questions above.
- First reader (Opus): 1 sentence not understood, 2 in part; missing dependency line; no visible result in the example. Corrected by Fable afterwards. The reader said the package is not for them: a finding about the reader profile, not the text (item 3).

## What was not checked

Nothing was run: the example's output for `double` is read from the code; links were not fetched; that `csr * 2` leaves `csr` unchanged rests on SciPy's behaviour. `CHANGELOG.md` was moved, not fact-checked. No private-data check exists in the project; the files were searched for personal names by hand.

## Where the rest is

Briefs, the sub-agents' reports, the draft notes and the first reader's report stayed in the session's scratch folder (`second-case/run-v5/`), not in the repository. The run's own record: `field-test.md`.
