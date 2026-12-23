# sparseconverter

sparseconverter is a small Python library that converts an array between the dense (every value stored) and sparse (only the non-zero values stored) formats of NumPy, SciPy and pydata `sparse`, and of CuPy where it is installed, with one call, and tells which of these formats an array is in.

Without it, code that should accept arrays from more than one of these libraries recognises each format itself and calls a different conversion for each pair, or it accepts one format and leaves the conversion to every caller. With sparseconverter, the code names the format it wants; the library detects the format it was given and picks the conversion. It also tests the installed libraries for known bugs and works around them: a SciPy sparse matrix may store one position twice or positions out of order; where the installed version of pydata `sparse` would read such a matrix wrongly, sparseconverter first sorts the entries and adds up repeated ones, on a copy. In the cases it handles, the author of the calling code need not know these bugs.

CuPy, which keeps arrays on a graphics card (GPU), is optional: every conversion among the other three libraries works without it.

## Installation

```
pip install sparseconverter
```

Needs Python 3.10 or later; tested on 3.10 to 3.14 on Linux, Windows and macOS.

`pip install "sparseconverter[cupy]"` adds the `cupy` package; [CuPy's installation guide](https://docs.cupy.dev/en/stable/install.html) says which CuPy package fits a given CUDA version.

## First steps

```python
import numpy as np
import sparseconverter as spc


def as_gcxs(arr):
    # Whatever format the caller passes, go on with one
    return spc.for_backend(arr, spc.SPARSE_GCXS)


a1 = np.array([
    (1, 0, 3),
    (0, 0, 6)
])
a2 = as_gcxs(a1)

print("a1 is", spc.get_backend(a1), "and a2 is", spc.get_backend(a2))
```

```
a1 is numpy and a2 is sparse.GCXS
```

The target is the format the function's code works on: NumPy is dense, SciPy's sparse formats are 2D, pydata `sparse`'s n-dimensional (list below).

"Backend" is the code's word for a format. For an object in no supported format, `for_backend` raises `UnknownBackendError`; with `strict=False` it returns the object unchanged. The number type (dtype) is kept, except for the CuPy sparse formats below. A 2D-only target (SciPy sparse, CuPy sparse, `numpy.matrix`) keeps an n-dimensional array's first axis and flattens the rest.

More: [`examples/usage.py`](https://github.com/LiberTEM/sparseconverter/blob/main/examples/usage.py), [`examples/advanced.py`](https://github.com/LiberTEM/sparseconverter/blob/main/examples/advanced.py).

## Supported formats

Each format has a constant that names it; the linked documentation describes the sparse storage layouts COO, CSR, CSC, GCXS and DOK.

* [NumPy](https://numpy.org/doc/stable/), dense: `NUMPY` (`numpy.ndarray`), `NUMPY_MATRIX` (`numpy.matrix`, 2D only)
* [SciPy sparse](https://docs.scipy.org/doc/scipy/reference/sparse.html), sparse, 2D only, in SciPy's older "matrix" and newer "array" interface: `SCIPY_COO`, `SCIPY_CSR`, `SCIPY_CSC` (`coo_matrix`, `csr_matrix`, `csc_matrix`), `SCIPY_COO_ARRAY`, `SCIPY_CSR_ARRAY`, `SCIPY_CSC_ARRAY` (`coo_array`, `csr_array`, `csc_array`)
* [pydata `sparse`](https://sparse.pydata.org/en/stable/), sparse, n-dimensional: `SPARSE_COO`, `SPARSE_GCXS`, `SPARSE_DOK`
* [CuPy](https://docs.cupy.dev/en/stable/), on a CUDA GPU, only with CuPy installed: `CUPY` (`cupy.ndarray`, dense), `CUPY_SCIPY_COO`, `CUPY_SCIPY_CSR`, `CUPY_SCIPY_CSC` (the same matrices of `cupyx.scipy.sparse`: sparse, 2D only). The sparse ones hold float32, float64, complex64 and complex128, CSR also bool; another dtype is converted to the one of these that `result_type(arr, format)` returns (for example uint8 to float32, int64 to float64).
* `CUDA`: for code that runs on a CUDA GPU but keeps its data in NumPy arrays, as LiberTEM does. Converting between `NUMPY` and `CUDA` returns the array unchanged; `get_backend` reports it as `NUMPY`.
* Sets of formats, to state what a routine supports or to test an array (`spc.get_backend(arr) in spc.SPARSE_BACKENDS`): `CPU_BACKENDS`/`CUPY_BACKENDS`, `DENSE_BACKENDS`/`SPARSE_BACKENDS`, `ND_BACKENDS`/`D2_BACKENDS` and others.

## Further functions

* `cheapest_pair` picks, from possible source and target formats, the pair with the lowest estimated cost (`conversion_cost`); with it, a routine supporting several formats converts its input into the cheapest (`examples/advanced.py`). The estimates were measured on one machine for one case: shape (32, 512, 512), float32, density 0.1.
* `make_like` converts a result to a target array's format and shape, undoing the flattening; it takes `strict` too.
* `benchmark_conversions(shape, dtype, density, backends=...)` converts random data between every pair of the given formats and checks each result, which checks an installation; without CuPy, pass `backends=spc.NOCUPY_BACKENDS`.

## Development

sparseconverter is developed primarily for sparse data support in [LiberTEM](https://libertem.github.io). Development status: alpha. PyTorch arrays are not supported. The workarounds, for particular versions of pydata `sparse`, CuPy or CUDA, are in the [source](https://github.com/LiberTEM/sparseconverter/blob/main/src/sparseconverter/__init__.py). Changes: [changelog](https://github.com/LiberTEM/sparseconverter/blob/main/CHANGELOG.md). Problems: the [GitHub repository](https://github.com/LiberTEM/sparseconverter). Licence: MIT.
