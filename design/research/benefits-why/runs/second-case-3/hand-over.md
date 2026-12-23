# Hand-over: the new README of sparseconverter

Written by an agent (the session, Opus) on 2026-12-23, branch `readme-benefits-3`. Not reviewed by a person. The maintainer could not be reached during the run; they left notes (`owner-notes.md`). Nothing is pushed or posted.

## To confirm first

The round with the maintainer (step 6) was not held. What their notes answer is used; the rest is here.

- **1** The why, with its markers (`why.md`, `why-derived.md`). The notes give the point for the user, first-hand: the package hides the bugs and workarounds that conversions across formats and library versions need, so that it "just works"; and the README should be short. **The why is thin** on everything else: no first-hand words on what was done before the package and what went wrong with it, whom it is for besides LiberTEM, or the moment it became a package. The text keeps to what the code and the person-written records (first README, commit messages) say, and states no motive beyond the notes.
- **2** The product statement (`product-statement.md`), first sentence: "sparseconverter is a small Python library that converts an array between the dense and sparse formats of NumPy, SciPy and pydata `sparse`, and of CuPy where it is installed, with one call, and tells which of these formats an array is in; it takes care of the flattening to 2D, the dtype limits of CuPy's sparse formats and the bugs of particular library versions that such conversions run into, so that code accepting many array formats works without its author knowing them." Its differences to the old text are listed in that file. The blind argument checks corrected it once (16 formats only with CuPy; flattening, not reshaping; dtypes only for CuPy sparse targets); no version was confirmed by the person.
- **3** The readers (`readers.md`), above all the reader who lives in the before: a Python developer who knows Python, NumPy arrays and the idea of sparse storage, and nothing of SciPy sparse, pydata `sparse` or CuPy. Set by the skill's rule, since nobody said who it is. Is that the reader you want?
- **4** The frame (`frame.md`): the README is also the PyPI page; an install line was added; the changelog moved word for word to `CHANGELOG.md`.
- Open questions (from the material: code, tests, examples, packaging, CI, the git log, the old README and its history; no issues or pull requests were read):
  - **5** How did you convert between these formats before the package (in LiberTEM or elsewhere), and what did a normal day of it look like?
  - **6** When did you first think "this has to be a package of its own", and what had just happened?
  - **7** What did you not know, or fear to get wrong, with the libraries alone?
  - **8** Who else is it for, and what should they be able to do ten minutes after finding it?
  - **9** When does a user take `CUDA` rather than `cupy`, and what would be lost with the CPU formats alone?
  - **10** Are there other sources (users' reports, a funder's call)?
- **11** What is kept in `design/research/benefits-readme/` and why: see `README.md` in that folder. Briefs, drafts and check reports stay in the session's scratch folder, which a restart erases.

## The text

`README.md` (commit 1872bb3 and later): 703 words, first screen 201 (the old README: 625 words, its first screen 22, its changelog about 260 of them). `CHANGELOG.md`: the old changelog, moved word for word (not rewritten, not fact-checked).

Where each pressure point is struck:
- The bugs taken care of, with one example (the person's words, `why.md`): first screen, second paragraph; the body names the libraries concerned under "Development" and links the source; the bugs are not listed (what the product hides stays hidden).
- One call; the input's format detected; what the reader does without it: first screen, second paragraph.
- Works without CuPy: first screen, last line; "Installation".
- Unknown input raises, dtype kept, flattening to 2D, identity: "First steps".
- Choosing a format, cost estimate, `make_like`, self-test, `CUDA` for LiberTEM: "Supported formats", "Further functions", "Development".

Coverage: `outline.md` (both directions). Facts of the old text left out, with reasons: the drafter's notes (scratch), summarised: the Python 3.7 "Known issues" (unsupported since 0.4.0; its advice, `benchmark_conversions`, kept); the "Still TODO" plans (PyTorch now reads "not supported"); "(at least) 3.14" (no source); per-class documentation links (one per library); "efficient intermediate format" (fixed per pair, not chosen). Cut for length after the first reader: `get_converter`, `check_shape`, `get_device_class`, the forms `result_type` takes.

## Findings and what became of them

- Argument checks (two, blind): 0b, 0d/C1, 0e, 0f, F5, F1d corrected in the statement and the arguments (`arguments.md`, "The blind checks").
- Fact checks (two, blind) on the draft: ten findings, six made by both; all applied in the rework (`brief-11-rework.md` lists them as S1-S2, F1-F10).
- First reader (on the reworked text, 654 words): four answers match the product statement and the why; 4 unknown terms on the first screen, 10 sentences not understood in the whole text; all ten reworded by Fable (cut three sentences for length).
- Second, fresh first reader (on the corrected text, 703 words): four answers match; 3 unknown terms on the first screen, 6 sentences not understood. Not corrected in this run (cost and pace); what remains:
  - **23** The install line does not say that `pip install sparseconverter` brings SciPy and pydata `sparse` (a lookup outside the README; `pyproject.toml` dependencies). One clause fixes it; the draft had it, the rework cut it for length.
  - **24** No default for the reader's own target format: "code written with NumPy calls: `spc.NUMPY`" would be one; whether to recommend it is the maintainer's call.
  - **25** The flattening (First steps) does not point to `make_like`, the way back.
  - **26** "In the cases it handles" leaves the reader asking which cases it does not handle; `NOCUPY_BACKENDS` appears without being in the list of sets; `result_type` is not said to be the package's own; what `CUDA` is for stays unclear to a reader without a GPU; whether to trust `cheapest_pair` for one's own data.

## Questions about the product (not the text)

- **12** The `cupy` extra installs PyPI's `cupy`, which CuPy's installation guide calls the source package, conflicting with the `cupy-cudaNNx` wheels the project's own GPU tests install (`pyproject.toml`; `azure-pipelines-data.yml:28`). Which should a user install? The README points to CuPy's guide and recommends nothing.
- **13** `_test_GCXS_supports_non_canonical` re-raises (`raise  # FIXME remove`, `src/sparseconverter/__init__.py:207-209`), so the intended fallback never runs.
- **14** On the normal path, a caller's non-canonical SciPy CSR/CSC is handed to pydata `sparse` without a copy (`218-219`); by the pydata documentation's source listing, `from_scipy_sparse` canonicalises it in place. Not verified by running.
- **15** `get_converter` defaults to `strict=False` and returns a pass-through for an unknown pair; `examples/usage.py` presents it as the faster path.
- **16** `get_backend` may import CuPy while scanning formats where CuPy is installed (`1259-1272`, `136-141`).
- **17** `benchmark_conversions` defaults to all formats and fails without CuPy (`1429`).
- **18** `cheapest_pair` raises `KeyError` for an unknown source format (`None`, `1307`).
- **19** The SciPy >= 1.8 check catches `ModuleNotFoundError`, but a missing attribute raises `AttributeError` (`81-84`).
- **20** `typing-extensions` is declared but not imported (`pyproject.toml`).
- **21** Whether `arr.dtype in {np.float32, ...}` holds for a dtype object decides whether the GPU path at `585`, `597` and the like is taken; not settled without running.
- **22** `CHANGELOG.md` is not in `MANIFEST.in`; whether the sdist should carry it.

## Not checked

- Nothing of the project was run: not the example (its output line is the old README's), not the tests, not pre-commit (flake8, pyroma), which would check the package metadata the README feeds.
- The README's changelog link (`blob/main/CHANGELOG.md`) returns 404 until this branch is merged.
- The reader's version: PyPI shows the README of the last release (0.6.0); its code equals this commit's except the version string (`git diff v0.6.0 HEAD -- src`), so the text describes nothing 0.6.0 lacks, but PyPI shows the new text only after the next release.
- The project has no check for private data; `why.md` holds no names of third parties.

## Models and cost

In `field-test.md`.
