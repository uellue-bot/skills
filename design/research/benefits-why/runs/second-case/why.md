# Step 3: the why

Written by the session (Fable), derived; nobody was asked (the maintainers could not be reached in this run).

Read for it: the whole git history (143 commits: the messages, and `README.md` at ab95beb, d96a644, 804b830, 6236e05 and HEAD 4fa675d); the code's comments (`src/sparseconverter/__init__.py`); `pyproject.toml`; the issues and pull requests the history names, with `werkstatt-read LiberTEM/sparseconverter N` on 2026-12-18: 4, 5, 15, 26, 27, 37, 44, 51, 52, 60, 61, 75, 79 (54 and 63 are release pull requests, not read). No requirements document, no stakeholder record and no design records exist. No commit carries an agent's trailer (two `Co-authored-by` lines name the second maintainer), so the README's earlier versions and the commit messages count as the maintainers' own first-hand texts. The two maintainers, by commits: Dieter Weber (63), Alexander Clausen (41); their tracker accounts are `uellue` and `sk1p`.

Markers: `[answered]` a maintainer's own words, quoted, with where; `[record]` any other text; `[derived]` the session's reading of code or history; `[assumed]` the session's guess. No `[relayed]` line was found.

## Before

- W1 `[answered]` "All dense and sparse array libraries already do support format detection, creation and export from and to various formats, but with different APIs, different sets of formats and different sets of supported features -- dtypes, shapes, device classes etc." (`README.md`, commit 6236e05, Dieter Weber, 2022-12-20; still in HEAD)
- W2 `[answered]` "As an example, efficient conversion from a dense CuPy array `arr` to `sparse.COO` can be done by `sparse.COO(cupyx.scipy.sparse.coo_matrix(arr).get())`." (`README.md` at 804b830, Dieter Weber, 2022-09-07; removed from the README in 6236e05)
- W3 `[derived]` The alternatives by name are the array libraries' own conversion calls, as the converter table uses them: NumPy (`numpy.asarray`, `numpy.asmatrix`), SciPy (the `scipy.sparse` constructors, `.toarray()`), PyData sparse (`from_numpy`, `from_scipy_sparse`, `todense`, `to_scipy_sparse`, `asformat`), CuPy (`cupy.array`, `cupy.asnumpy`, `.get()`, the `cupyx.scipy.sparse` constructors). (`src/sparseconverter/__init__.py:360-940`)
- W4 `[assumed]` Doing nothing: a routine accepts one format, usually a NumPy array, and its caller converts, or the routine fails on anything else. No source.

## Push

- W5 `[answered]` "However, both `scipy.sparse.coo_matrix` and `cupyx.scipy.sparse.coo_matrix` only support 2D arrays. On top of that, `cupyx.scipy.sparse.coo_matrix` only supports floating point dtypes and `bool`." (`README.md` at 804b830) A property, not a moment.
- W6 `[answered]` Moments met after the library existed, in the maintainers' words: "Detection and workaround for" an issue of PyData sparse (its number 602) and one of CuPy (its number 7713) (changelog 0.3.2, commit 5f4655c, Dieter Weber, 2023-07-11); "Since `sparse==0.18.0` it seem to be the {csc,csr,coo}_array types, not {csc,csr,coo}_matrix as before." under the title "URGENT! Default return type seems to have changed", with "This affects LiberTEM" (pull request 79, text id PR_kwDOH8J2787FKYij, created 2026-02-20, not edited, by `uellue`; commit 34c00f1). That these are the push is `[derived]`: they show that the array libraries' behaviour changes between versions and that the library absorbed it.
- Nothing found: the moment the project was begun, and what had just happened.

## Pull

- W7 `[answered]` "This project creates an unified API for all conversions between the supported formats and takes care of details such as reshaping, dtype conversion, and using an efficient intermediate format for multi-step conversions." (`README.md`, 6236e05; still in HEAD)
- W8 `[answered]` "That way it can help to implement format-specific optimized versions of an algorithm, to specify which formats are supported by a specific routine, to adapt to availability of CuPy on a target machine, and to perform efficient conversion to supported formats as needed." (`README.md`, 6236e05; still in HEAD)
- W9 `[answered]` "`sparseconverters` provides such tested conversion functions between all supported formats, including a rough cost metric based on benchmarks." (`README.md` at 804b830; removed in 6236e05)

## Anxiety

- Nothing found in a person's words about what holds someone back from adopting it.
- W10 `[record]` What the code and metadata say about its limits, written by the maintainers: the cost values are "Measured with a run of benchmark_conversions on a \"representative machine\" aka my laptop" and "FIXME improve cost basis based on real use cases." (`src/sparseconverter/__init__.py:977-980`); the package is classified "Development Status :: 3 - Alpha" (`pyproject.toml`); "Still TODO: PyTorch arrays; More detailed cost metric based on more real-world use cases and parameters." (`README.md`, HEAD).
- W11 `[answered]` "Running the benchmark function `benchmark_conversions()` can help to debug such issues since it performs all pairwise conversions and checks for correctness." (`README.md`, 6236e05, under "Known issues"; still in HEAD)

## Habit

- Nothing found.

## For whom, and for whom not

- W12 `[answered]` "This project is developed primarily for sparse data support in LiberTEM." (`README.md`, d96a644, Dieter Weber, 2022-09-05; still in HEAD)
- W13 `[answered]` "This library is targeted at projects that want to support a wide range of array formats as input, output or for calculations." (`README.md` at d96a644); reworded in 6236e05 to "This library can help to implement algorithms that support a wide range of array formats as input, output or for internal calculations." (still in HEAD)
- W14 `[record]` The second maintainer on the consumer: "do we need to release `sparseconverter`, update the constants exposed via `UDFProtocol`, and add a constraint to ensure the new version in LiberTEM?" (pull request 52, review id PRR_kwDOH8J2786N_yEg, created 2024-10-21, not edited, by `sk1p`)
- For whom not: nothing found in a person's words. `[derived]` It does not serve formats outside its list: PyTorch arrays are "Still TODO" (`README.md`, HEAD), and an array of an unknown type raises `UnknownBackendError` by default (`__init__.py:1343-1351`).

## The variants

- W15 `[answered]` The `CUDA` backend: "For that reason it includes the backend `CUDA`, which indicates a NumPy array, but targeting execution on a CUDA device." (`README.md`, d96a644; still in HEAD; "that reason" is LiberTEM, W12)
- W16 `[answered]` `numpy.matrix`: "to support result of aggregation operations on scipy.sparse matrices" (`README.md`, d96a644; still in HEAD)
- W17 `[answered]` Without CuPy: "Graceful behavior if CuPy is not installed." (pull request 5, text id PR_kwDOH8J2785F7y1Z, created 2022-12-21, not edited, by `uellue`); "The CuPy classes are loaded dynamically so that everything works without installed CuPy." (docstring, `__init__.py:107-109`)
- W18 `[answered]` SciPy sparse arrays beside sparse matrices: "Since we dropped Python 3.7 we can require `scipy>=1.8`, which means we have scipy sparse arrays available." (pull request 52, text id PR_kwDOH8J2785-9ynx, created 2024-10-17, not edited, by `uellue`) It says why it became possible, not why it was wanted.
- When a user takes which format: nothing found. `[derived]` The library leaves the choice to its user and offers `cheapest_pair` to make it by conversion cost (`__init__.py:1312-1328`).

## No longer needed

All `[derived]` from the code; no person's words found.

- W19 Which call converts format A to format B, for each pair (`_ConverterDict`, `__init__.py:340-974`).
- W20 Flattening to two dimensions for the 2D-only formats and reshaping back (`_flatsig`, `__init__.py:270-278`; `make_like`, `:1403-1426`).
- W21 Raising the dtype where a CuPy sparse format does not support it (`_adjust_dtype_cupy_sparse`, `:524-547`; `result_type`, `:228-258`).
- W22 Whether CuPy is installed, when only CPU formats are used (`_get_lazy`, `:136-148`; `__getitem__`, `:955-967`).
- W23 Checks for known bugs of the array libraries, done on first use (`:180-209`, `:483-524`).
- W24 Which of several formats is cheapest to convert to (`cheapest_pair`, `conversion_cost`).

## Is the why thin?

By the skill's test, **no**: first-hand words say what was done before (W1, W2), what was wrong with it (W1, W5) and whom the product is for (W12, W13). All of them are sentences of the README's earlier versions, written by a maintainer.

What is still missing, and would have been asked: the moment the project was begun (the push is on record only as a property); what holds a developer back from depending on it, and what keeps the old way in use (anxiety, habit: nothing found); for whom it is not; when a user should take which format; what the maintainers themselves no longer think about (W19 to W24 are the session's reading of the code).
