# Hand-over: a new README for sparseconverter, from a benefits argumentation

Written by an agent (Claude Fable 5.2) on 2026-12-18 on the local branch `readme-benefits`. Not reviewed by a person. Nothing is pushed or posted; publishing any of it is the maintainers' act. Nothing of the project was run: every statement about behaviour is read from the code.

## For the maintainers: to confirm first

The maintainers could not be reached during this work, so nothing below was asked. Questions are numbered once across this file.

**The why** (`why.md`). In your own recorded words, from earlier versions of the README: the array libraries convert between formats "with different APIs, different sets of formats and different sets of supported features"; the library is for "projects that want to support a wide range of array formats as input, output or for calculations" and is "developed primarily for sparse data support in LiberTEM". By the method's test the why is therefore not thin. Still open:

- **1** How did LiberTEM handle different array formats before this library, and what did adding one more format look like then?
- **2** When did you decide the conversions needed a library of their own, and what had just happened?
- **3** What were you unsure of, or afraid to get wrong, when converting by hand between these libraries?
- **4** Who besides LiberTEM uses it, or should, and what should they be able to do ten minutes after finding it?
- **5** What do you no longer have to think about since it exists? (The README's list of what the library takes over is read from the code, not from you.)
- **6** When does a user take which format, and when is `cuda` the right one outside LiberTEM?
- **7** What would make you advise someone against depending on it (the alpha classifier, the cost values from one run, anything else)?
- **8** Are there other sources to read: user questions, LiberTEM discussions on sparse support, a paper or report that describes the need?

**The product statement** (`product-statement.md`), to confirm:

- **9** "sparseconverter is a Python library that tells which array format an array is in and converts it to any of 16 dense and sparse formats with one call: NumPy arrays, SciPy sparse matrices and arrays, PyData `sparse` arrays and, where CuPy is installed, CuPy's dense arrays and sparse matrices on a graphics card. It is for code that is to accept, return or compute with several array formats." It differs from the old first line ("Format detection, identifiers and converter matrix ... focusing on sparse arrays") in saying what a user gets and naming the libraries; from the old text also in counting `cuda` among the 16 identifiers, in three device classes instead of "CPU vs CuPy-based", and in saying that CuPy is optional.

**The readers** (`readers.md`), to confirm:

- **10** The text is written for someone who knows NumPy and `scipy.sparse.csr_matrix`, has heard of CuPy and has never used PyData `sparse`. Is that someone you want to reach, or is the README for people who know all four libraries? This reader is assumed, not on record.

**The frame** (`frame.md`):

- **11** The changelog moved unchanged to `CHANGELOG.md` (the README is also what PyPI shows). Is that wanted?
- **12** The new README has 2903 words against 625 (448 without the changelog); its first screen has 261 words against 22. It adds installing, the comparison with doing the conversions by hand, a table of the 16 formats and the sets, the functions, limits, help and development. Is that length wanted, or should the tables go to a document of their own?

## For agents: the detail

### The text

`README.md` (2903 words by `wc -w`, markup and addresses included) and `CHANGELOG.md` (the old README's changelog, identical but for one blank line). Commits on `readme-benefits`: 6bf184a, 1486915, 15a6765, 3322cb9, 007f04e and the last one of the branch.

### Where each pressure point is struck

`draft-check.md` has the table (first screen: one call for every pair; the two-dimensional formats; with and without CuPy; names and sets. Body: library faults and SciPy's two kinds of sparse object; dtypes; the cost table; tests and self-test; detection; single formats, functions, limits). None is unused.

### Coverage

`outline.md`: every inventory area and variant has a section, or "left out, because". Left out on purpose: the type aliases, `__version__`, `chain`, `prod`, error paths, release and CI habits. `draft-notes.md`: each fact of the old text that was dropped and why ("efficient", "focusing on sparse arrays", the conda command of the known issue).

### Findings and what became of each

- Arguments: 22 rows, checked by two sub-agents apart from each other; 8 claimed more than the code gives and were reworded, none dropped (`arguments.md`, last section).
- Draft: 8 findings of the session (`draft-check.md`), 23 applied findings of the two fact checks, 6 answered without change (`fact-check-decisions.md`).
- First reader (`checks/first-reader.md`), reading only the first screen as the assumed reader: **what it is**: a library that tells which kind of array an object is and converts it to any of 16 formats with one call; **for them?** partly: it fits code with several formats, and they handle only two; **without it**: `isinstance` and `.toarray()`, at the cost of memory and a lookup per new type; **next**: the format list, the install line, the example. All four agree with the product statement and the why. One event caused by the text (the constants for the reader's own case were only in a table further down) was mended with one sentence after the example. Not mended: the example comes before installing (the outline's order), and its target `sparse.GCXS` is a format this reader does not know; the reader would stop at the paragraph on library faults.

### Questions about the product (nothing is filed anywhere)

- **13** The sets of dtypes that decide whether a CuPy conversion works on the graphics card hold scalar types (`src/sparseconverter/__init__.py:528-534`), and the code asks `arr.dtype in ...`. By one checker's reading a dtype object is not found in such a set, so only bool data would take that route. Not run (NumPy is not installed where this was written): `python -c "import numpy as np; print(np.dtype('float32') in {np.float32})"` decides it. The README therefore says nothing about where such a conversion runs.
- **14** The workaround for the complex128 fault of CuPy covers dense CuPy to CuPy sparse only; the paths to SciPy CSR/CSC and to `sparse.GCXS` (`:592-614`, `:628-639`) build the same matrices without it. Missing, or not needed?
- **15** `raise  # FIXME remove` (`:207-209`) makes the fallback of the PyData `sparse` check unreachable.
- **16** The SciPy version check (`:81-84`) catches `ModuleNotFoundError`; a missing attribute raises `AttributeError`.
- **17** `typing-extensions` is a required dependency and is never imported.
- **18** `make_like` with its default refuses a one-axis result for a two-dimensional target with a message that does not name the fix (`:1376-1378`). The README explains it; should the message?
- **19** `cheapest_pair` over the formats of `examples/advanced.py` makes a `sparse.DOK` input dense (cost table `:1207-1221`). The README says so; should the example or the docstring?
- **20** The extra `cupy` installs the package `cupy`, while CuPy's installation page names a package per CUDA version.
- **21** `get_backend` walks a frozenset, so whether an installed CuPy is imported for a CPU array varies between processes; a CuPy failing with another error than `ImportError` could then break detection.
- **22** `chain` and `prod` are public by name and undocumented: meant for users? `_GCXS_to_cupy` (`:570-578`) is overwritten and would return a SciPy matrix; `:833` is never true; `allowed = BACKENDS` (`:544-545`) is unreachable; a space is missing in the message at `:509-511`; the self-test's check is a bare `assert` (`:1493`).
- **23** The known issue concerns Python 3.7, which is no longer supported: keep it?
- **24** W8's "format-specific optimized versions of an algorithm" is in the text as half a sentence on `get_backend`; is there an example to show?

### What was not checked

That `pip install sparseconverter` resolves on PyPI; addresses outside the repository beyond those the comparison fetched (`spares.md` lists them; the page of `sparse.DOK` was not reached); whether the job with a graphics card also runs for pull requests; PyData `sparse`'s release notes for 0.18; every output (the example's output is the old README's; the two other code blocks are marked or taken from a test). The comparison "with the array libraries alone" was made on paper by an agent from the libraries' documentation and reviewed by nobody; its row S9 misreads the `make_like` test as the README once did. The advice to pass only sparse formats to `cheapest_pair` is the drafter's, not yours.

### Models and cost

`field-test.md` has the table per step. Sub-agents: inventory, variants, walker, one of each pair of checkers and the first reader on Claude Opus 5.5; the other checker of each pair, the draft and the rework on Claude Fable 5.2; the session on Claude Fable 5.2. Estimated total at list price: about $30.
