# sparseconverter

sparseconverter is a Python library that tells which array format an array is in and converts it to any of 16 dense and sparse formats with one call: NumPy arrays, SciPy sparse matrices and arrays, PyData `sparse` arrays and, where CuPy is installed, CuPy's dense arrays and sparse matrices on a graphics card.

It is for code that is to accept, return or compute with several array formats.

Each of these array libraries converts to and from some of the others, but with its own calls, its own set of formats and its own limits on shapes and dtypes. A function that accepts several kinds of array needs a test per library to tell what came in, and a different conversion call per pair of formats, found in the manuals of four libraries. sparseconverter takes over these parts:

- **One call for every pair.** `for_backend(arr, name)` converts any supported array to the format with that name ("backend" is this library's word for an array format). A conversion exists for every pair of the 16 formats (pairs with a CuPy format need CuPy).
- **Shapes.** Ten of the formats, SciPy's sparse matrices among them, are treated as two-dimensional: an array with more dimensions keeps its first axis and has the rest flattened.
- **With and without CuPy.** The library works without CuPy: the other formats are detected and converted, with no check in the calling code.
- **Names for formats.** Each format has a string constant, and sets group them, so that a routine can state which formats it accepts.

## Example

```python
import numpy as np
import sparseconverter as spc

a1 = np.array([
    (1, 0, 3),
    (0, 0, 6)
])

# array conversion
a2 = spc.for_backend(a1, spc.SPARSE_GCXS)

# format determination
print("a1 is", spc.get_backend(a1), "and a2 is", spc.get_backend(a2))
```

```
a1 is numpy and a2 is sparse.GCXS
```

`spc.SPARSE_GCXS` is the constant for `sparse.GCXS`, one of the sparse formats of PyData `sparse` that hold any number of dimensions. `get_backend` returns the name of an array's format as a string. The constants of the other formats, `spc.NUMPY` and `spc.SCIPY_CSR` among them, are listed under [Supported formats](#supported-formats).

Two longer examples are in the repository: [`examples/usage.py`](https://github.com/LiberTEM/sparseconverter/blob/main/examples/usage.py) goes through most functions one by one, and [`examples/advanced.py`](https://github.com/LiberTEM/sparseconverter/blob/main/examples/advanced.py) shows a routine that states which formats it supports and converts its input to one of them.

## Installing

```
pip install sparseconverter
```

This also installs NumPy, SciPy (1.8 or newer) and PyData `sparse` (0.12 or newer). The library needs Python 3.10 or newer.

CuPy is optional. The extra `sparseconverter[cupy]` installs the package named `cupy`. CuPy's [installation page](https://docs.cupy.dev/en/stable/install.html) names other packages, one per CUDA version (the project's own test on a graphics card installs `cupy-cuda13x`), so follow that page to pick the package that fits your machine and install it beside sparseconverter.

## What the library takes over

The table compares, for the questions that come up when a function is to work with several array formats, what there is to do with the array libraries alone and what sparseconverter does.

| Question | With the array libraries alone | With sparseconverter |
|---|---|---|
| How do I turn each kind of input into the one format my calculation uses? | A different call for each pair of formats, each looked up in the manual of one of the libraries. | `for_backend(arr, target)` for any supported array. With CuPy, its table of conversions holds all 256 pairs of the 16 formats; a missing one is an error when the library builds the table. |
| What kind of array did my caller hand me? | One test per library. | `get_backend(arr)` returns the format's name, or `None` for an object of no supported type. Classes that derive from each other (`numpy.matrix` from the NumPy array, in some SciPy versions the sparse arrays from the sparse matrices) are told apart. Subclasses of the supported classes are recognised; this is in the code and not covered by a test. With the name, a routine can branch to a version written for that format. |
| What if the machine has no CuPy? | An import that is allowed to fail, and a matching check at every later place that handles a CuPy array. | Nothing to write for the formats that do not need CuPy. Asking for a CuPy format without CuPy raises an import error. A CuPy that is installed but does not work is not detected; `examples/advanced.py` shows a check for it. |
| SciPy has two kinds of sparse object, the older matrices and the newer arrays. Does my code handle both? | Learn the difference and treat both kinds, on the way in and on the way out. | Both kinds are formats of their own (COO, CSR and CSC each as matrix and as array). The library accepts and returns both. |
| How do I get an array on the graphics card into a sparse array without losing its shape or its dtype? | Choose between converting on the graphics card, where the sparse formats hold two dimensions and few dtypes, and copying to main memory first; and keep the original shape to restore it. | With CuPy, the conversion from a dense CuPy array to a PyData `sparse` array is one call and keeps the shape. |
| How do I hand the result back in my caller's format and shape? | A different route for each format the caller may use. | `make_like(res, target)` converts `res` to the format of `target` and reshapes it to the shape of `target`. Tested with `sparse.COO` and `scipy.sparse.coo_matrix` results converted into NumPy and `scipy.sparse.coo_matrix` targets. |
| Which formats hold more than two dimensions? | The manuals of three libraries. | Two sets: `ND_BACKENDS` and `D2_BACKENDS`, listed under [Supported formats](#supported-formats). |

Put together, a function that sums over the last axis of any supported array and returns the result in the format and shape of an array `out` of the caller looks like this (a sketch that was not run, without output):

```python
import sparseconverter as spc

def sum_last_axis(arr, out):
    x = spc.for_backend(arr, spc.SPARSE_COO)  # any supported format in
    res = x.sum(axis=-1)                      # computed by PyData sparse
    return spc.make_like(res, out)            # format and shape of `out`
```

By default `make_like` raises a `ValueError` when the shape of the result does not match the target's. This happens in the sketch when `out` is of a two-dimensional format, a SciPy sparse matrix for example, and the sum has one axis: `(n,)` is not `(n, 1)`. Reshape the result to `out.shape` first, or pass `strict=False`, which accepts any reshape of matching size.

Three things stay with the function's author:

- **Which format to compute in.** The library names the sparse formats (`SPARSE_BACKENDS`) and offers `cheapest_pair` to choose by conversion cost, with the limits described under [Functions](#functions).
- **What an axis means for flattened data.** `for_backend` does not restore the earlier shape on the way back from a two-dimensional format; `make_like` reshapes to the shape of its target.
- **Checking the results against each other.** Converted to NumPy arrays, the results for different input formats can be compared. `benchmark_conversions` checks the conversions, not the function.

**Changes and faults of the array libraries.** The library tries out the installed libraries for four known faults and routes around those it finds, in the conversions that check for them. One is of PyData `sparse`, with CSR or CSC input that has duplicate or unsorted entries ([pydata/sparse 602](https://github.com/pydata/sparse/issues/602)); it is tried out at the first conversion it affects. Three are of CuPy, tried out together at the first conversion with a CuPy format: [cupy 7035](https://github.com/cupy/cupy/issues/7035) for complex128 CSR matrices, routed around in the conversions from dense arrays to CuPy's sparse matrices; [cupy 7713](https://github.com/cupy/cupy/issues/7713) for boolean CSR matrices with duplicates; and old versions that cannot build a sparse COO matrix from a dense array. Where the first and the last of the CuPy faults coincide, converting a dense complex128 array to one of CuPy's sparse matrices raises a `NotImplementedError` that asks for an upgrade of CuPy or CUDA. With PyData `sparse` 0.18.0, the maintainers observed that it returns SciPy sparse arrays where it returned sparse matrices before; the library wraps the result, so that the format asked for comes back with either. This is in the code; no test runs both versions.

**Tests.** The tests convert every pair of formats with 13 dtypes (fewer where the source is one of CuPy's sparse formats) and, for the SciPy and CuPy sparse matrices, also input with duplicate and unsorted entries. Where they run, with and without CuPy, is said under [Development and tests](#development-and-tests).

## Supported formats

Each format has a constant whose value is a string: the dotted name of the class, except `numpy`, `cupy` and `cuda`.

| Constant | Value and class | Sparse or dense | Dimensions | Needs CuPy |
|---|---|---|---|---|
| `NUMPY` | [`numpy`](https://numpy.org/doc/stable/reference/generated/numpy.ndarray.html) (`numpy.ndarray`) | dense | n | no |
| `NUMPY_MATRIX` | [`numpy.matrix`](https://numpy.org/doc/stable/reference/generated/numpy.matrix.html) | dense | 2 | no |
| `CUDA` | `cuda` (a `numpy.ndarray`, see below) | dense | n | no |
| `SPARSE_COO` | [`sparse.COO`](https://sparse.pydata.org/en/stable/api/COO/) | sparse | n | no |
| `SPARSE_GCXS` | [`sparse.GCXS`](https://sparse.pydata.org/en/stable/api/GCXS/) | sparse | n | no |
| `SPARSE_DOK` | `sparse.DOK` ([PyData `sparse`](https://sparse.pydata.org/en/stable/)) | sparse | n | no |
| `SCIPY_COO` | [`scipy.sparse.coo_matrix`](https://docs.scipy.org/doc/scipy/reference/generated/scipy.sparse.coo_matrix.html) | sparse | 2 | no |
| `SCIPY_CSR` | [`scipy.sparse.csr_matrix`](https://docs.scipy.org/doc/scipy/reference/generated/scipy.sparse.csr_matrix.html) | sparse | 2 | no |
| `SCIPY_CSC` | [`scipy.sparse.csc_matrix`](https://docs.scipy.org/doc/scipy/reference/generated/scipy.sparse.csc_matrix.html) | sparse | 2 | no |
| `SCIPY_COO_ARRAY` | [`scipy.sparse.coo_array`](https://docs.scipy.org/doc/scipy/reference/generated/scipy.sparse.coo_array.html) | sparse | 2 | no |
| `SCIPY_CSR_ARRAY` | [`scipy.sparse.csr_array`](https://docs.scipy.org/doc/scipy/reference/generated/scipy.sparse.csr_array.html) | sparse | 2 | no |
| `SCIPY_CSC_ARRAY` | [`scipy.sparse.csc_array`](https://docs.scipy.org/doc/scipy/reference/generated/scipy.sparse.csc_array.html) | sparse | 2 | no |
| `CUPY` | [`cupy`](https://docs.cupy.dev/en/stable/reference/generated/cupy.ndarray.html) (`cupy.ndarray`) | dense | n | yes |
| `CUPY_SCIPY_COO` | [`cupyx.scipy.sparse.coo_matrix`](https://docs.cupy.dev/en/stable/reference/generated/cupyx.scipy.sparse.coo_matrix.html) | sparse | 2 | yes |
| `CUPY_SCIPY_CSR` | [`cupyx.scipy.sparse.csr_matrix`](https://docs.cupy.dev/en/stable/reference/generated/cupyx.scipy.sparse.csr_matrix.html) | sparse | 2 | yes |
| `CUPY_SCIPY_CSC` | [`cupyx.scipy.sparse.csc_matrix`](https://docs.cupy.dev/en/stable/reference/generated/cupyx.scipy.sparse.csc_matrix.html) | sparse | 2 | yes |

"2" in the column of dimensions means that the library treats the format as two-dimensional and flattens all axes but the first when it converts to it; a one-dimensional array becomes a single column `(n, 1)`.

The constants are grouped in sets (each a `frozenset`):

| Set | Members |
|---|---|
| `BACKENDS` | all 16 |
| `CPU_BACKENDS` | the 11 formats of NumPy, PyData `sparse` and SciPy |
| `CUPY_BACKENDS` | the 4 CuPy formats |
| `CUDA_BACKENDS` | the 4 CuPy formats and `CUDA` |
| `NOCUPY_BACKENDS` | the 12 that do not need CuPy: `CPU_BACKENDS` and `CUDA` |
| `ND_BACKENDS` | the 6 with n dimensions |
| `D2_BACKENDS` | the 10 treated as two-dimensional |
| `SPARSE_BACKENDS` | the 12 sparse formats |
| `DENSE_BACKENDS` | the 4 dense formats |

Notes on single formats:

- **`numpy.matrix`** is supported because aggregations on SciPy sparse matrices return it.
- **SciPy sparse arrays** (`coo_array`, `csr_array`, `csc_array`) are supported since version 0.4.0.
- **`CUDA`** names a NumPy array that is meant for use on a CUDA device. The library is developed primarily for sparse data support in [LiberTEM](https://libertem.github.io), and includes this identifier for that reason. The array itself carries no mark: converting to `CUDA` returns a NumPy array, and `get_backend` reports a NumPy array as `numpy`, never as `cuda`.
- **CuPy's sparse matrices and dtypes.** The library builds the three `cupyx.scipy.sparse` formats only with the dtypes float32, float64, complex64 and complex128, and CSR also with bool. A source of another dtype is raised by NumPy's promotion rules to one of these: 8-bit and 16-bit integers and, for COO and CSC, `bool` become float32; 32-bit and 64-bit integers float64. `result_type` tells the resulting dtype beforehand. All other conversions keep the dtype.
- **Where CuPy is installed**, the library may import it also when it is handed an array of another format.

## Functions

The library is one module without a command line. The reference for each function is its docstring in [`src/sparseconverter/__init__.py`](https://github.com/LiberTEM/sparseconverter/blob/main/src/sparseconverter/__init__.py); there is no documentation site.

| Function | What it does |
|---|---|
| `for_backend(arr, backend, strict=True)` | Converts `arr` to the format named by `backend`. An object of no supported type raises `UnknownBackendError`, a subclass of `ValueError`, with the type in its message, and an unknown format name a `ValueError`; with `strict=False` the object is returned unchanged in both cases. |
| `get_backend(arr)` | Returns the name of the format of `arr`, or `None`. |
| `get_converter(source_backend, target_backend, strict=False)` | Returns the function that converts between the two formats, which can save the lookup in an inner loop. Unlike `for_backend`, it is not strict by default: for a pair it does not know, it returns a function that passes the array through unchanged. With `strict=True` it raises a `ValueError`. Without CuPy, a pair with a CuPy format raises an import error in either mode. |
| `make_like(arr, target, strict=True)` | Converts `arr` to the format and shape of `target`, for assigning a result into an array of another format. By default it checks the shape first with `check_shape`; it does not broadcast. With `strict=False` it skips the shape check and passes an object of no supported type through unchanged. |
| `check_shape(arr, shape)` | Raises a `ValueError` if the shape of `arr` does not fit `shape`; for an array in a two-dimensional format it expects the flattened form. |
| `result_type(*args)` | Returns a dtype that holds all dtypes or arrays among the arguments and that all formats among the arguments support. `result_type(np.uint8, spc.CUPY_SCIPY_COO)` is float32 (from the tests). |
| `cheapest_pair(source_backends, target_backends)` | Returns the pair of a source and a target format with the lowest value in the cost table. |
| `conversion_cost(source_backend, target_backend)` | Returns the value of the cost table for the pair, a number roughly proportional to the cost of the conversion. |
| `get_device_class(backend)` | Returns `'cuda'` for `CUDA`, `'cupy'` for the CuPy formats, and `'cpu'` for the others and for `None`. |
| `benchmark_conversions(shape, dtype, density, backends=BACKENDS, repeats=10, warmup=True)` | Runs every conversion between the given formats on random data, checks each result against the NumPy original, prints the times and returns them. |

**The cost table.** `cheapest_pair` and `conversion_cost` read a table with one value for each pair of formats. The values are mean times in seconds of ten repeats after a warm-up, from one benchmark with `benchmark_conversions`, with an array of shape (32, 512, 512), dtype float32 and 10 % non-zero values. They are a rough guide and are not measured on the machine or the data of the user. Two consequences:

- A dense format can come out cheapest. With the formats that `examples/advanced.py` supports (`NUMPY`, `SPARSE_COO`, `SPARSE_GCXS`, `CUPY`), the table ranks NumPy lowest for a `sparse.DOK` input, so that this input would be made dense. One way to keep sparse data sparse is to pass only sparse formats as targets, for example the intersection of the supported formats with `spc.SPARSE_BACKENDS`.
- `cheapest_pair` does not look whether CuPy is installed. The caller passes only the formats that are usable, as `examples/advanced.py` does.

**Checking an installation.** `benchmark_conversions` serves as a self-test, since it converts between all given formats and compares the results. By default it takes all 16 formats and so needs CuPy. Without CuPy, pass the formats to test, as the project's tests do:

```python
import sparseconverter as spc

spc.benchmark_conversions(
    shape=(3, 5, 7), dtype=float, density=0.1,
    backends=spc.CPU_BACKENDS, repeats=1, warmup=False
)
```

It prints one line for each pair of formats and raises an `AssertionError` where a result differs from the original.

## What it does not do

- It computes nothing on the arrays and adds no format of its own. After a conversion, the calling code works with the array library of the target format and its interface; the library offers no common interface for computing on different formats.
- It supports no format outside the 16. Support for PyTorch arrays is named as still to do and is not built.
- It does not measure conversion costs itself: the cost table is fixed, see [Functions](#functions). A more detailed cost measure, based on more real-world cases and parameters, is named as still to do and is not built.
- The package is classified as alpha ("Development Status :: 3 - Alpha").

Known issue: with CuPy 8.3, `cudatoolkit` 10.1 and Python 3.7 (which the library no longer supports), conversions sporadically produced invalid data structures for CuPy's sparse CSC matrices, for unknown reasons. This does not happen with current versions; `benchmark_conversions` helps to find such faults.

## Help

Questions and bug reports go to the issue tracker of the repository: https://github.com/LiberTEM/sparseconverter/issues.

## Development and tests

The library is developed at https://github.com/LiberTEM/sparseconverter.

To run the tests from a clone of the repository:

```
pip install -e .[test]
pytest tests/
```

These are the commands of the continuous integration, which adds options for timing and coverage. It runs on every push and pull request, on Linux, Windows and macOS with Python 3.10 to 3.14 and without CuPy, so that the conversion tests with a CuPy format or `cuda` are skipped there. A further job runs the tests with CuPy on a machine with a graphics card, with Python 3.13, on pushes to the main branch and to branches whose names start with `v`.

The cost table is produced with the notebook [`scripts/benchmark.ipynb`](https://github.com/LiberTEM/sparseconverter/blob/main/scripts/benchmark.ipynb), which needs CuPy.

## Changelog

The changes of each release are in [`CHANGELOG.md`](https://github.com/LiberTEM/sparseconverter/blob/main/CHANGELOG.md).

## Licence

MIT, see [`LICENSE`](https://github.com/LiberTEM/sparseconverter/blob/main/LICENSE).
