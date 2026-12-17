# Clean-room second scorer: report

`check2.py` in this folder is a second scorer written from `RULES.md` alone. The first
scorer, `checker/check.py`, was never opened. It was only run as a program on small test
models, and its printed answers were compared with those of `check2.py`.

## Result

After alignment the two scorers give the same `program_bits` (exactly) and the same
`data_bits` (to 11 decimal places; per nuclide to 13) on all nine models below, and the
same verdict on 495 of 496 small test models. The one exception is a test model that is
nondeterministic on purpose (see ambiguity 17).

The first version of `check2.py`, written before any comparison, already agreed on the
three example models. It disagreed with the first scorer on 91 of the first 480 test
models. Every one of those 91 traces to a sentence of `RULES.md` listed below.

## Comparison table

`data_bits` here is the unrounded sum of the per-nuclide bits that each scorer writes
with `--detail`. Both scorers print it rounded to 0.1 bit in their JSON.

| Model | sha256 of the scored copy (first 12) | program_bits, check.py | program_bits, check2.py | data_bits, check.py | data_bits, check2.py | Difference in data_bits | Largest per-nuclide difference (bits) | total_bits (both) |
|---|---|---|---|---|---|---|---|---|
| `models/uniform.py` | `c49c25211154` | 96 | 96 | 40736.673226191 | 40736.673226191 | 0.0e+00 | 7.1e-15 | 40832.7 |
| `models/ldm_static.py` | `7b6267959dad` | 891 | 891 | 31501.349770970 | 31501.349770970 | 3.6e-12 | 1.4e-14 | 32392.3 |
| `models/ldm_online.py` | `54319423d7b8` | 1878 | 1878 | 29649.323447613 | 29649.323447613 | 0.0e+00 | 7.1e-15 | 31527.3 |
| `fleet/coder/model.py` | `854a5bf294fd` | 2880 | 2880 | 19908.065034353 | 19908.065034353 | 0.0e+00 | 7.1e-15 | 22788.1 |
| `fleet/local/model.py` | `bd365ca3789e` | 2564 | 2564 | 18244.678060526 | 18244.678060526 | 0.0e+00 | 7.1e-15 | 20808.7 |
| `fleet/macro/model.py` | `b237fb76dde9` | 1875 | 1875 | 18533.787969828 | 18533.787969828 | 0.0e+00 | 7.1e-15 | 20408.8 |
| `fleet/order/model.py` | `89d3a72bc2ca` | 2919 | 2919 | 20938.456746989 | 20938.456746989 | 3.6e-12 | 7.1e-15 | 23857.5 |
| `fleet/shell/model.py` | `f14fe557f6cb` | 3362 | 3362 | 20281.069335925 | 20281.069335925 | 0.0e+00 | 7.1e-15 | 23643.1 |
| `fleet/symmetry/model.py` | `97fb0df95cec` | 2969 | 2969 | 20857.564764674 | 20857.564764674 | 7.3e-12 | 7.1e-15 | 23826.6 |

Scored on 2026-12-17 at 06:48 UTC. Largest difference between the two sums: 7.3e-12 bits.

Fleet models were copied at the time shown and both scorers ran on the same copy; the
hash identifies the copy. `fleet/redteam/` has no `model.py` and was not scored.

## Ambiguities in RULES.md

"Changed" means `check2.py` first did something else and was brought into line with the
first scorer. "Same" means the first reading already matched.

| # | Rule text | First reading in check2.py | What the first scorer does | Proposed wording | check2.py |
|---|---|---|---|---|---|
| 1 | "a further `ceil(log2 V)` bits" | 0 bits per use when V = 1 | 1 bit per use when V = 1; equal for V = 2..33 | "a further `max(1, ceil(log2 V))` bits" | Changed |
| 2 | "Constants cost ..." (lists None, True, False, `...`, int, float, string) | A bytes literal priced like a string; an imaginary literal like a float | Refuses both: "constant type not allowed" | Add: "Bytes and imaginary literals are not allowed." | Changed |
| 3 | "`8 * bytes + 8` bits for a string" | Bytes = length of the UTF-8 encoding of the string's value | Same (`"é"` is 2 bytes; `"\n"` is 1) | "`8 * len(value.encode('utf-8')) + 8` bits, value being the string after escapes" | Same |
| 4 | "a statement that consists only of a string" | Any expression statement that is one string constant, anywhere in the file; f-strings and other bare constants are charged | Same | "Any statement that is a single plain string literal is free, wherever it stands; an f-string statement is charged." | Same |
| 5 | "Every node costs 5 bits" | Every node `ast.walk` yields, the `Module` root included; a shared operator object counts once per occurrence; `arguments`, `arg`, `keyword`, `alias`, `comprehension` count | Same | "Every node that `ast.walk` yields, `Module` included, as parsed by Python 3.13" (the tree differs between Python versions) | Same |
| 6 | "The uses are: ..." | Only the listed uses; the module in `from M import x` and type-parameter names are not uses; `numpy.linalg` is one identifier | Same | Add: "Nothing else is a use; a dotted module name is one identifier." | Same |
| 7 | "`q = sum_k w_k Normal(mu, s_k^2 + sigma^2)`" | Weights are divided by their sum | Same: (0.45, 0.05) scores as (0.9, 0.1) | Add: "The weights are divided by their sum." | Same |
| 8 | (no conditions on w, s, mu) | w >= 0, s >= 0, all finite | w > 0 (a zero weight is refused), s >= 0, all finite, mu finite | Add: "Each w must be > 0, each s >= 0, and mu, w, s finite." | Changed |
| 9 | "It returns `(mu, s)` or `(mu, [(w1, s1), ...])`" | Real numbers only; any iterable of pairs is a mixture | Outer value: tuple or list of length 2. Second item is a mixture exactly when it is a list or tuple; otherwise `float()` is applied, as it is to mu, w and s. So `True` and `'2e4'` pass; a generator, `zip` or 2-D array is an error | "The value is a tuple or list of two items. The second is a mixture if it is a list or tuple of pairs; every number is converted with `float()`." | Changed |
| 10 | "`-log2(q(x) * sigma)`" | Computed with logarithms, so a far-off prediction costs a finite number instead of infinity | Same; a non-finite result (s = 1e160, where s squared overflows) is refused, and mu = 1e160 raises OverflowError | Add: "The cost is computed in log space. A non-finite cost is refused." | Changed (refusal) |
| 11 | "It returns a permutation of the indices" | A sequence of integers; `order = None` means no order | `int()` is applied to each item, so 3.7 and `'3'` mean 3; any iterable is taken; if the name `order` exists it is called | "It returns an iterable; `int()` of its items must be each index once." | Changed |
| 12 | "`predict` is called once per nuclide" | The function found after loading is used throughout | The name is looked up again at every call: a file that rebinds `predict` switches model mid-run | Add: "The name `predict` is looked up at each call." (or forbid rebinding) | Changed |
| 13 | "`known` is a read-only dict" | A `mappingproxy` over the scorer's dict, in decode order | Same: `isinstance(known, dict)` is False; assignment raises TypeError | "a read-only mapping (not a `dict` instance), iterated in decode order" | Same |
| 14 | "Imports other than `math` and `numpy`" | Exactly those two modules; `from math import *` allowed | `numpy.linalg` is also accepted, no other submodule; `import *` is refused; `from numpy import X` is refused when X is a banned attribute or starts with `_` | "Only `math`, `numpy` and `numpy.linalg` may be imported; no `import *`." | Changed |
| 15 | "names or attributes that start with `_`" | Any identifier use with one leading underscore: names, arguments, definitions, keywords, aliases | Attributes with one leading underscore. Names only with two: `_x` and `_` are accepted. Only `Name` nodes are checked, never arguments, definitions, keywords or aliases | "attributes that start with `_`, and variable names that start with `__`" (or tighten the scorer to match the present text) | Changed |
| 16 | "`getattr`, `eval` and the rest of the list in `checker/check.py`" | An independent list of 20 names and 40 attributes | 30 builtin names refused as a variable name, even as an assignment target, and 39 attribute names (lists below) | Print both lists in RULES.md. A variable called `type`, `id`, `next`, `iter`, `input`, `object` or `bytes` gets a file refused | Changed |
| 17 | "A run must be deterministic" | An obligation on the author; not checked | Not checked: a test model that reads a memory address from `str(predict)` scored 40777.7, 40767.8 and 40749.8 in three runs, with no error | "The scorer runs each file twice in fresh processes and refuses it if the totals differ." | Same (neither checks) |
| 18 | "the common arithmetic and lookup exception classes" | ArithmeticError, ZeroDivisionError, OverflowError, FloatingPointError, LookupError, KeyError, IndexError | ArithmeticError, ZeroDivisionError, OverflowError, FloatingPointError, KeyError, IndexError, ValueError, TypeError, Exception, StopIteration. LookupError is not defined | List the ten names | Changed |
| 19 | (not in RULES.md) | Every statement Python accepts is allowed | `with`, `match`, `type X = ...`, `async def` and `try ... except*` are refused: "construct not allowed" | Add: "`with`, `match`, `type` aliases, `async` and `except*` are not allowed." | Changed |
| 20 | "prints one JSON object" | Bits added with `math.fsum`; detail rows in table order; an error inside the model ends in a traceback; exit status 0 on refusal | Running sum in decode order (differs from `fsum` only past the 15th digit, so only for totals above 1e15); detail rows in decode order; a model error is reported as `{"model", "error"}`; exit status 1 | State the rounding (0.1 bit), the order of summation and the row order | Changed |

Names the first scorer refuses as a variable (found by trying all 150 public builtin
names): `breakpoint bytearray bytes callable classmethod compile delattr dir eval exec
exit getattr globals hasattr help id input iter locals memoryview next object open
property quit setattr staticmethod super type vars`.

Attributes it refuses (found by trying 1,077 candidate names): `DataSource cr_frame
ctypes ctypeslib dump dumps errstate f2py f_back f_globals f_locals format format_map
frombuffer fromfile fromiter fromregex fromstring genfromtxt gi_frame info lib load loads
loadtxt memmap random save savetxt savez savez_compressed seterr seterrcall show_config
stride_tricks tb_frame testing tobytes tofile`.

Builtins defined when a submission runs: the 28 listed in RULES.md, the ten exception
classes of row 18, `print`, and `None`, `True`, `False`. Others (`repr`, `chr`, `ord`,
`hash`, `complex`, `format`, `hex`, `bin`, `issubclass`, `LookupError`, ...) raise
NameError when reached.

## Gaps found while probing

1. **File access through numpy is not caught.** The test model
   `import numpy as np; f = np.ma.core.builtins.open("data/SOURCE.md"); t = f.read()`
   is scored by the first scorer without complaint. `np.ma.core.builtins` is Python's
   full `builtins` module, so `open`, `getattr` and `eval` are all reachable as
   attributes, which are not on the attribute list. RULES.md forbids this, but nothing
   enforces it. `check2.py` gives such a file the same score and reports the event in an
   extra JSON key, `audit_flags` (here `["open 'data/SOURCE.md'"]`). All nine models in
   the table have an empty `audit_flags`. Only a harmless documentation file was opened
   in this test; no model was built on it.
2. **Determinism is not checked** (row 17).
3. **The 600-second limit was not exercised.** No test ran that long. `check2.py` uses an
   alarm signal and refuses; what the first scorer does is unknown.
4. **The ban lists are known only as far as probing went.** A name outside the 150 + 1,077
   candidates could be on the first scorer's list and missing from `check2.py`.

## Data checks

Done independently of both scorers.

- `data/ame2020_gs.csv`: 2,549 data rows, header `Z,N,A,mass_excess_keV,sigma_keV`, ASCII,
  5 fields per row, sha256 `9ef84401f6f7...af5b377`.
- A = Z + N in every row. Rows are sorted by (A, Z), strictly increasing, so no duplicate.
  2,549 distinct (Z, N).
- Every uncertainty is positive (smallest 0.000013 keV, largest 840 keV). No `#`, no blank.
  12C is absent. Z runs 0..110, N 0..160, A 1..270.
- Spot values (keV): neutron 8071.3181; 1H 7288.971064; 2H 13135.722895; 4He 2424.91587;
  16O -4737.0021; 56Fe -60607.16; 62Ni -66746.4; 208Pb -21748.5; 238U 47307.7. All match
  the expected values.
- Against a textbook liquid-drop formula, residuals for A >= 20 have rms 3,965 keV, largest
  positive 3,529 keV, and most negative -34,938 keV at Z=5, N=16 (a light nucleus far from
  stability, where that formula is known to fail). No sign of a shifted column.
- **Rebuild from source.** The wheel `pynucastro-3.2.0-py3-none-any.whl` was downloaded
  from PyPI, `nubase_4.mas20.txt` extracted (sha256 `1585a5eea86c...77df9859`), and
  `make_table.py` run on it: the output is byte-identical to `ame2020_gs.csv`.
- **Independent parse.** A separate parser, written from the format block at the top of
  the NUBASE file, finds 3,558 ground-state lines: 1,008 with a `#` (estimated), 1 with
  zero uncertainty (12C), and 2,549 kept. Keys and literal strings equal the CSV.
- `make_table.py` reads columns 1:3, 5:8, 19:31 and 32:42, which is what the NUBASE format
  block says. `SOURCE.md` matches what was found.

## How the comparison was made

496 small models were written, each isolating one sentence of the rules: 109 on program
cost and imports, 103 on the return value, `order` and `known`, 268 on bans, statements and
numpy imports, 16 on leftovers. Each was scored by both programs, and `program_bits`, the
per-nuclide bits, `mu` and whether the file was refused were compared. Of the 158 test models that both scorers refuse, 154 get the same error text (first 90 characters compared); the other 4 differ only in wording.
