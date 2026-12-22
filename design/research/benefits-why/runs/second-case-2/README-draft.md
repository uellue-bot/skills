# sparseconverter

sparseconverter is a Python library that converts arrays between the formats of NumPy, SciPy's sparse module and the `sparse` package (pydata) with one call, and tells which of these formats an array is in. A sparse array stores only its nonzero entries; each library has its own formats for that.

It is for authors of numerical code that accepts arrays of several of these types, or works in one of them internally.

Without it, such code has one branch per array type, written with each library's own conversion functions: it tells the types apart, reshapes for formats that hold only two dimensions, and remembers what the caller passed to hand the same back. On the way it meets the libraries' bugs and the differences between their versions. sparseconverter exists to hide this complexity behind a slim interface, so that conversion just works: every pair of formats has a tested conversion, and known bugs of the installed libraries are detected and worked around where possible, so that its user does not need to know them.

By default it is installed without CuPy and covers the formats on the CPU; with CuPy, the same calls also cover CuPy's arrays on a graphics card (GPU). Installing and a first example follow.

## Installing

```
pip install sparseconverter
```

pip installs NumPy, SciPy and `sparse` too. This needs Python 3.10 or newer; 3.10 to 3.14 are tested on Linux, Windows and macOS, without CuPy. The `cupy` extra adds CuPy, whose formats need a CUDA device; they are tested with Python 3.13 and CUDA 13:

```
pip install "sparseconverter[cupy]"
```

## Usage

`for_backend` converts an array to the format a computation needs, `make_like` hands the result back in the caller's format and shape, and `get_backend` names an array's format (its "backend").

```python
import numpy as np
import sparseconverter as spc


def double(arr):
    # SCIPY_CSR names scipy.sparse.csr_matrix, which holds two
    # dimensions only: a (2, 3, 4) input arrives as (2, 12).
    csr = spc.for_backend(arr, spc.SCIPY_CSR)
    result = csr * 2  # a new matrix: csr is not written to
    return spc.make_like(result, arr)


a1 = np.array([(1, 0, 3), (0, 0, 6)])
a2 = spc.for_backend(a1, spc.SPARSE_GCXS)
print("a1 is", spc.get_backend(a1), "and a2 is", spc.get_backend(a2))

a3 = double(a2)
print(spc.get_backend(a3), a3.shape)  # read from the code: sparse.GCXS (2, 3)
```

```
a1 is numpy and a2 is sparse.GCXS
```

`for_backend` returns the input itself when it already has the target format, and a converted array may share its data with the input: copy before writing in place.

For an array type they do not know, `for_backend` and `make_like` raise `UnknownBackendError`; with `strict=False` they hand it back unconverted.

## What it takes care of

- **The libraries underneath.** Their known bugs are detected once, when a conversion first needs it, and worked around; differences between their versions are absorbed. In one case (an old CuPy with complex128 data) no workaround exists, and the error asks for an upgrade.
- **Shape.** `numpy.matrix` and the SciPy and CuPy sparse formats hold two dimensions only and receive the array flattened to (first axis, product of the others); `make_like` checks and restores the caller's shape.
- **Look-alike types.** SciPy has COO, CSR and CSC each as a matrix and as an array; they are separate formats here, and `make_like` hands back the kind the caller passed.

## Supported formats

Without CuPy:

- `numpy.ndarray`, `numpy.matrix`
- `scipy.sparse`: `coo_matrix`, `csr_matrix`, `csc_matrix`, `coo_array`, `csr_array`, `csc_array`
- `sparse.COO`, `sparse.GCXS`, `sparse.DOK`
- `cuda`: a name for a NumPy array meant for a CUDA device, included for LiberTEM; converting to it gives a plain NumPy array.

With CuPy: `cupy.ndarray` and `cupyx.scipy.sparse`: `coo_matrix`, `csr_matrix`, `csc_matrix`. CuPy's sparse matrices hold only float32, float64, complex64 and complex128, CSR also bool; any other dtype, such as an integer, is converted to a floating point dtype on the way to them. Every other conversion keeps the dtype.

## More

The [examples](https://github.com/LiberTEM/sparseconverter/tree/main/examples) show `get_converter` (the conversion function, looked up once before a loop; for an unknown format, one that changes nothing, or `ValueError` with `strict=True`), `cheapest_pair` (the cheapest conversion among given source and target formats), `conversion_cost` (of one pair), `check_shape`, `get_device_class`, and sets of formats such as `CPU_BACKENDS`.

`benchmark_conversions(shape, dtype, density)` times every pairwise conversion and checks each result against NumPy, as a self-test; pass `backends=spc.CPU_BACKENDS` unless CuPy and a GPU are available.

## Limits

- It converts and detects; it does no computation on arrays.
- Not supported: other SciPy sparse formats (BSR, DIA, DOK, LIL), other formats of the `sparse` package, PyTorch, JAX and other array types.
- The cost figures are a fixed table from one benchmark run, not measured on the user's machine.

## Background, licence, changelog

sparseconverter is developed primarily for sparse data support in [LiberTEM](https://libertem.github.io). Licence: [MIT](https://github.com/LiberTEM/sparseconverter/blob/main/LICENSE). Changes: [CHANGELOG.md](https://github.com/LiberTEM/sparseconverter/blob/main/CHANGELOG.md). Help: the [issue tracker](https://github.com/LiberTEM/sparseconverter/issues).
