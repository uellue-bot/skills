# A reader inside the library's audience reads the draft (Sonnet)

Derived by an agent, 2026-12-22; not a source. Profile: writes numerical Python, converts between NumPy and `scipy.sparse` by hand, has heard of `sparse` and CuPy. This is the kind of reader the rule changed in f470779 asks for; the run's own reader knew only NumPy and said "not for me". The reader's final report, word for word; not reviewed by a person. The example's output is incomplete in the draft because nothing of the package was run.

**Part 1: lines 1-9 only**
(1) A Python library that converts between NumPy, scipy.sparse and pydata `sparse` array formats in one call, and tells which format an array has.
(2) Yes. "authors of numerical code that accepts arrays of several of these types" and "NumPy, SciPy's sparse module and the `sparse` package" describe me.
(3) Branch per type, `.toarray()`, `csr_matrix(...)`, hand-reshaping, and remembering what the caller passed. The text names exactly this, and the shape bug I hit is in it.
(4) `pip install sparseconverter`, then the example. The text ends with "Installing and a first example follow", so it tells me.
Try today: yes. It is a small pip install and it targets my bug. It lost me slightly at "its user does not need to know them" (abstract), but the pitch held.

**Part 2: through Usage**
Sentences not understood (3):
- L7 "hide this complexity behind a slim interface, so that conversion just works" (claim, no example)
- L25 "(its "backend")" (does a backend mean the library or the format?)
- L45 "# read from the code: sparse.GCXS (2, 3)" (why not printed? the output block at L48-50 shows only line 1, so what a3 prints is not shown)

Terms without a usable explanation (6):
- "backend" (L25, L42; never defined)
- `SCIPY_CSR`, `SPARSE_GCXS` (constants; L33 explains one only in a comment)
- "GCXS" (L41)
- `make_like` "format and shape" (L25; the shape rule appears only in a code comment)
- "strict=False" (L54)
- "UnknownBackendError" (L54: when would it arise for me?)

Code without what it does for me (3):
- L32-37 `double`: the comment explains the shape quirk, but not why this beats `.toarray()`.
- L40-42: a1/a2 conversion; the print shows nothing useful to me.
- L44-45: a3 line (output absent).

**Skim**
Missing: a before/after comparison with my hand-written code; what the (2, 3, 4) -> (2, 12) -> back round trip looks like in a real call; a plain list of function signatures; dtype and copy behaviour near the top; performance cost of conversion; whether it works for sparse input that must stay sparse (no densify).
Cut: the LiberTEM `cuda` bullet (L69); `benchmark_conversions` and the cost-table paragraph (L77, L83) from the front; the "Background" heading could shrink to one line.
