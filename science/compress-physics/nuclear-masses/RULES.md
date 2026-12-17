# Rules (v2): compress the nuclear mass table

**Data.** `data/ame2020_gs.csv` holds the 2,549 ground-state mass excesses that
NUBASE2020 lists as measured (no `#`), with their uncertainties, in keV. 12C is left
out because its mass excess is zero by definition.

**Submission.** One Python file that defines `predict(Z, N, sigma, known)` and,
optionally, `order(nuclides)`. Scores are defined on Python 3.13 with numpy 2.5.3.

- `order(nuclides)` receives the list of `(Z, N, sigma)` for every nuclide, in table
  order (by A, then Z). It returns an iterable; `int()` of its items must give each
  index from 0 to 2,548 exactly once. That is the order in which the masses are
  decoded. Default: table order.
- `predict` is called once per nuclide, in that order; the name is looked up at each
  call. `known` is a read-only mapping `{(Z, N): mass_excess_keV}` of the nuclides
  already decoded, in decode order. It is not a `dict` instance.
- `predict` returns a mixture of at most 8 Gaussians for the true mass excess in keV,
  as a tuple or list in one of three forms:
  `(mu, s)`; `(mu, [(w1, s1), ..., (wk, sk)])`, a common mean with several scales; or
  `[(w1, mu1, s1), ..., (wk, muk, sk)]`. If the first item is itself a tuple or list,
  the value is read as the third form, and every item must be a tuple or list of
  three. Otherwise it must have two items, and the second is a list of pairs exactly
  when it is a tuple or list. `float()` is applied to every number. Each w must be
  greater than 0, each s at least 0, and every number finite. The weights are divided
  by their sum.
- Module-level state is allowed, so a model may learn from `known` as it goes.

**Score.** `total_bits = program_bits + data_bits`. Lower is better.

- `data_bits` is the sum over nuclides of `-log2(q(x) * sigma)`, where
  `q = sum_k w_k Normal(mu_k, s_k^2 + sigma^2)` is the model's distribution for the true
  value blurred by the measurement error, `x` is the measured value and `sigma` its
  uncertainty. It is computed in log space, and a non-finite cost is refused. A perfect
  prediction costs about 1.33 bits.
- `program_bits` is read off the file's syntax tree as Python 3.13's `ast` module parses
  it. Every node that `ast.walk` yields costs 5 bits, the `Module` root and operator
  nodes such as `Add` included; the context markers `Load`, `Store` and `Del` are not
  counted. Each use of an identifier costs a further `max(1, ceil(log2 V))` bits, where V
  is the number of distinct identifiers in the file. The uses are: a `Name`; the
  attribute of an `Attribute`; the name of a function or class definition; each
  argument; each keyword-argument name; each import alias (twice if it has an `as`
  name); each name in `global` or `nonlocal`; a named exception handler. Nothing else is
  a use, and a dotted module name such as `numpy.linalg` is one identifier.
  **Each distinct identifier also pays once for its spelling:
  `8 * len(name.encode('utf-8'))` bits.**
  Constants cost, on top of their node: 1 bit for `None`, `True`, `False` and `...`;
  `2 * bit_length(|n|) + 2` bits for an integer n; for a float,
  `ceil(len(digits) * log2(10)) + (2 * bit_length(|exponent|) + 2) + 1` bits, where
  digits and exponent are those of `decimal.Decimal(text).as_tuple()` applied to the
  literal as written; `8 * len(value.encode('utf-8')) + 8` bits for a string, value being
  the string after escapes. Bytes and imaginary literals are not allowed.
- Comments are free. A statement that is a single plain string literal is also free,
  wherever it stands, and the checker deletes it before the program runs. An f-string
  statement is charged.

**Not allowed.** Any access to files, the network, the clock, random numbers or the
checker's own memory, by any route. The lists below are how the checker enforces this;
they are not the rule. A file that gets round them is disqualified.

- Imports: only `math`, `numpy` and `numpy.linalg`; no `import *`.
- `numpy`, as a submission sees it, is a fixed list of numeric functions and nothing
  else (list below). `empty` and `empty_like` are provided and return zeros.
- Variable names that start with `__`, and these names, even as assignment targets:

```
__import__ breakpoint bytearray bytes callable classmethod compile delattr dir eval exec
exit getattr globals hasattr help id input iter locals memoryview next object open
property quit setattr staticmethod super type vars
```

- Attributes that start with `_`, `gi_`, `cr_`, `ag_`, `co_`, `f_`, `tb_` or `func_`,
  and these attributes:

```
DataSource as_strided builtins byte_bounds char core cr_frame ctypes ctypeslib data
distutils dtypes dump dumps emath errstate exceptions f2py f_back f_globals f_locals fft
format format_map frombuffer fromfile fromiter fromregex fromstring genfromtxt getbuffer
getfield gi_frame info inspect lib load loads loadtxt lookfor ma matrixlib memmap mro
open os overrides polynomial random rec save savetxt savez savez_compressed seterr
seterrcall setfield setflags show_config source stride_tricks strides strings sys
tb_frame testing tobytes tofile tostring typing version with_traceback
```

- The statements `with`, `match`, `type` aliases, anything `async`, and `except*`.
- A run must be deterministic and finish within 600 seconds. The leaderboard scores
  every file twice, in fresh processes with different string-hash seeds, and refuses
  it if the totals differ.

**Why this is a fair code.** A decoder holding the program, the list of nuclides and
their uncertainties can rebuild the table one mass at a time, because each prediction
uses only masses already rebuilt. Everything a model knows is either written in the
program, and paid for in `program_bits`, or learned from masses already decoded, and
paid for in `data_bits`. Fitting a parameter to the full table and writing it into the
program is allowed; its digits are charged. Nothing the program can observe about its
own text is free: spellings are charged, and comments, free strings and line numbers
cannot be read back.

**Available builtins.**

```
abs all any bool dict divmod enumerate filter float frozenset int isinstance len list
map max min pow range reversed round set slice sorted str sum tuple zip
```

and the exception classes

```
ArithmeticError Exception FloatingPointError IndexError KeyError OverflowError
ValueError ZeroDivisionError TypeError StopIteration
```

plus `True`, `False`, `None` and a `print` that does nothing.

**Available numpy.** Top level:

```
abs absolute add all allclose amax amin any append arange arccos arccosh arcsin arcsinh
arctan arctan2 arctanh argmax argmin argsort argwhere around array array_equal asarray
atleast_1d atleast_2d average bincount broadcast_to cbrt ceil clip column_stack
concatenate convolve copy corrcoef cos cosh count_nonzero cov cross cumprod cumsum
deg2rad degrees delete diag diagonal diff divide dot e einsum exp exp2 expand_dims expm1
eye fabs flatnonzero flip float64 float32 floor floor_divide fmax fmin full full_like
gradient greater greater_equal hstack hypot identity inf inner insert int64 int32 interp
isclose isfinite isinf isnan kron less less_equal lexsort linspace log log10 log1p log2
logaddexp logical_and logical_not logical_or matmul max maximum mean median meshgrid min
minimum mod multiply nan nan_to_num nanmax nanmean nanmedian nanmin nanstd nansum ndim
negative newaxis nonzero not_equal ones ones_like outer partition percentile pi polyfit
polyval power prod quantile rad2deg radians ravel reciprocal remainder repeat reshape
rint roll round searchsorted shape sign sin sinh size sort sqrt square squeeze stack std
subtract sum swapaxes take tan tanh tensordot tile trace transpose tri tril triu trunc
unique var vdot vstack where zeros zeros_like
```

`numpy.linalg`:

```
lstsq solve inv pinv norm det slogdet svd eigh eigvalsh eig qr cholesky matrix_rank cond
multi_dot LinAlgError
```

**Free side information.** Which nuclides were measured, and each uncertainty.

**Run.** `python3 checker/check.py path/to/model.py` prints one JSON object, with
`data_bits` and `total_bits` rounded to 0.1 bit. Add `--detail out.csv` for the bits
spent on each nuclide, in decode order. `python3 tools/minify.py model.py` shortens the
names a file defines; `python3 tools/sandbox_scan.py` searches for objects a submission
should not be able to reach.

## Changes from v1

Round one found five faults in the v1 checker. No round-one model used any of them:
every one of them gets exactly the same `data_bits` under v2, and still does after all
of its own identifiers are renamed.

1. **Spellings were free.** A program can read its own identifiers back as strings (the
   keys of `dict(name=0)`, the text of a `NameError`), so names could carry data at no
   cost. Each distinct identifier now pays 8 bits per byte, once.
2. **numpy leaked the standard library.** `numpy.ma.core.builtins.open` and
   `numpy.char.overrides.inspect` passed the static check. A submission now gets a
   fixed list of numeric functions instead of the module.
3. **Line numbers were readable** through the code object of a generator, and blank
   lines are free. Attributes of code objects, frames and tracebacks are now refused.
4. **Free strings stayed in the program.** They are now deleted before it runs.
5. **`array.sum()` could fail** with "import not allowed", because numpy loads helper
   modules on first use through the submission's import hook. Those loads now succeed.

Also new in v2: mixtures whose components have different means (third return form).
Program costs rose by 150 to 1,250 bits per model, almost all of it the spelling charge.
