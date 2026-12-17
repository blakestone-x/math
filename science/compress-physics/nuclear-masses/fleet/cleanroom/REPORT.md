# Clean-room second scorer: report

`check2.py` in this folder is a second scorer written from `RULES.md` alone. The first
scorer, `checker/check.py`, was never opened. It was only run as a program on test models,
and its printed answers were compared with those of `check2.py`. Under rules v2 nothing in
`tools/` was opened or run. (During the v1 work one file there, `tools/last_scores.json`,
a list of scores, was printed once; no code in `tools/` was ever read.)

Part 0 covers rules v2.1, the current rules; nothing in `tools/` was opened or run for it
either. Part 1 covers rules v2. Part 2 is the earlier report on rules v1, kept
as written. The data checks are in Part 2 and still hold: the data file is unchanged.

## Part 0: rules v2.1

`check2.py` was brought to v2.1 from the text alone: `math` is a private namespace,
`known` is a fresh view of a copy at every call, each pair must be a tuple or list of
two, type parameters are refused, and a file still running at the time limit is stopped.
The first scorer prints `"rules": "2.1"`. All runs: 2026-12-17, 07:28 to 07:35 UTC.

- **Model files:** 33 of 33 agree (every `models/*.py` and `fleet/*/model*.py`). `program_bits`, `total_bits`, `rms_keV`, `median_abs_keV` and `worst` are identical. The largest difference in `data_bits` is 7.3e-12 bits; in one nuclide, 1.4e-14 bits.
- **Test files:** 842 of 844 agree: 37 of 37 new ones for v2.1, 310 of 311 from v2, 495 of 496 from v1.
- **Remaining disagreements:** two, `nondet_hash` and `nondet`. Both are nondeterministic on purpose, so two runs of either scorer differ. Neither scorer is wrong. (`nondet_hash` printed the same total in both this time, 40,737.0, from different predictions.)
- **First reading:** 2 of the first 34 new test files differed, both on the order of names in `str(math)` and `str(numpy)`, which the rules do not give. `check2.py` now follows the first scorer; neither was wrong.
- **The named cases, first scorer now:** `math_setattr` gets 40,736.8 bits (was 40,652.1) and `math.pi = 1e-300` gets 40,736.7 (was -1,231,507.4), both as `check2.py`. `fs_try_finally` is scored, at 283 program bits. A class whose `__eq__` or `__ror__` writes to what it is handed writes to a copy: the change shows in that call's own view and is gone at the next call, and clearing it changes nothing (six test files, same in both).

| Finding in Part 1 | Status under v2.1 |
|---|---|
| Fault 1: `math` shared with the scorer | Fixed in the first scorer |
| Fault 2: free string alone in `finally` | Fixed in the first scorer |
| Fault 3: `__eq__` reaches the dictionary behind `known` | Fixed in both |
| Fault 4: `check.py` alone does not check determinism | Still open, as written: the rules give the double run to the leaderboard |
| Ambiguities 1 to 7, 9, 10, 13 | Reworded as proposed; both scorers follow the new text |
| Ambiguity 8: `known` the same object at every call | Reworded the other way (a fresh view of a copy); both follow |
| Ambiguity 11: generic classes | Fixed: type parameters are refused by both (six new test files) |
| Ambiguity 12: the 600-second limit | Reworded; still not tested on the first scorer |

Still open:

1. **Time limit, first scorer: not tested.** A 600-second run was started and stopped unfinished when this report was due. `check2.py` was tested with the limit set to 3 seconds: an endless loop is refused at 3.1 s, loops that catch the time-out at 5.2 s, and one long call inside `sum` is ended at 13 s (message on stderr, exit status 1, no score).
2. **The order of names in the two namespaces** is not in the rules. First scorer: `math` sorted; `numpy` with `linalg` first, then the printed list, then `empty`, `empty_like`. Proposed: say so, or say that `str()` of a namespace must not be relied on.
3. `check2.py` prints the listed keys with the same values, and three more: `data_bits_unrounded`, `program_breakdown`, `audit_flags`.
4. The time-limit code of `check2.py` was changed after the 33 model files and the 807 older test files were rerun. Only the 37 new test files and the three example models were rerun with the final file. Nothing else in the file changed in between.

*Note added by the coordinator of the run after this part was written (2026-12-17, 07:45
UTC).* Item 1: the first scorer was given a hard stop and tested with the limit set to
3 seconds. Files that loop for ever in `predict`, in `order`, at load, or while catching
every exception are refused at 3.0 s; one call that never yields is ended by the system
at 13 s. Item 2: the rules now say that the order of names is not specified. Item 4:
the 33 model files were scored again by both scorers with the final version of each
file, and every printed value agrees.

## Part 1: rules v2

### Result

`check2.py` was first rewritten from the v2 text with no comparison. That version gave the
same `program_bits` and `data_bits` as the first scorer on the three example models, and
disagreed with it on 6 of 311 new test models. Four of the six come from one sentence
(row 1 below) and were aligned. The other two were left alone, because there the first
scorer is wrong (see "What the first scorer gets wrong").

After alignment:

- **Model files:** 33 of 33 agree (every `models/*.py` and
  `fleet/*/model*.py` present at 07:19 UTC): `program_bits` exactly, `data_bits` to
  within 7.3e-12 bits, each nuclide to within 1.4e-14 bits.
- **Test models for the changed sentences:** 308 of 311 agree. In `fs_try_finally` and `math_setattr` the first scorer is wrong (see below). `nondet_hash` is nondeterministic on purpose: two runs of either scorer differ.
- **The 496 test models of the v1 comparison, run again under v2:** 495 of 496 agree. The exception, `nondet`, is the test model that is nondeterministic on purpose.
- **Ban lists:** recovered from each scorer by trying 154 names and 1,084 attribute names. The two scorers refuse exactly the same 34 names and 117 attributes and provide the same 42 builtins, and these match the lists and prefixes printed in RULES.md exactly.

### Comparison table (v2)

`data_bits` is the unrounded sum of the per-nuclide bits each scorer writes with
`--detail`. Both scorers ran on the same copy of each file; the hash identifies the copy.

| Model | sha256 of the scored copy (first 12) | program_bits, check.py | program_bits, check2.py | data_bits, check.py | data_bits, check2.py | Difference in data_bits | Largest per-nuclide difference (bits) | total_bits (both) |
|---|---|---|---|---|---|---|---|---|
| `models/ldm_online.py` | `54319423d7b8` | 2702 | 2702 | 29649.323447613 | 29649.323447613 | 0.0e+00 | 7.1e-15 | 32351.3 |
| `models/ldm_static.py` | `7b6267959dad` | 1059 | 1059 | 31501.349770970 | 31501.349770970 | 3.6e-12 | 1.4e-14 | 32560.3 |
| `models/uniform.py` | `c49c25211154` | 248 | 248 | 40736.673226191 | 40736.673226191 | 0.0e+00 | 7.1e-15 | 40984.7 |
| `fleet/coder/model.py` | `854a5bf294fd` | 3664 | 3664 | 19908.065034353 | 19908.065034353 | 0.0e+00 | 7.1e-15 | 23572.1 |
| `fleet/fuse/model.py` | `ad84ab2bfd57` | 1888 | 1888 | 18309.269553726 | 18309.269553726 | 0.0e+00 | 5.3e-15 | 20197.3 |
| `fleet/fuse/model_fit_as_estimator.py` | `530e966c5332` | 4346 | 4346 | 18335.417413684 | 18335.417413684 | 0.0e+00 | 7.1e-15 | 22681.4 |
| `fleet/fuse/model_stencils_on_fit.py` | `808f921b33dc` | 4869 | 4869 | 18643.072196691 | 18643.072196691 | 0.0e+00 | 7.1e-15 | 23512.1 |
| `fleet/krige/model.py` | `b419b231c33e` | 2663 | 2663 | 18472.803583594 | 18472.803583594 | 3.6e-12 | 7.1e-15 | 21135.8 |
| `fleet/krige/model_local.py` | `81fecb6aca1f` | 2831 | 2831 | 18736.925884906 | 18736.925884906 | 0.0e+00 | 5.3e-15 | 21567.9 |
| `fleet/krige/model_onekernel.py` | `e04085cacdb1` | 3330 | 3330 | 18317.110187513 | 18317.110187513 | 0.0e+00 | 7.1e-15 | 21647.1 |
| `fleet/ledger/model_p0500.py` | `f322e8fb8e0a` | 471 | 471 | 23994.543178581 | 23994.543178581 | 0.0e+00 | 7.1e-15 | 24465.5 |
| `fleet/ledger/model_p1000.py` | `a539b74438d0` | 964 | 964 | 22541.201174263 | 22541.201174263 | 0.0e+00 | 7.1e-15 | 23505.2 |
| `fleet/ledger/model_p1500.py` | `073ceeaeed70` | 1421 | 1421 | 20101.217549373 | 20101.217549373 | 3.6e-12 | 7.1e-15 | 21522.2 |
| `fleet/ledger/model_p2000.py` | `9a6bb3fde98c` | 2000 | 2000 | 18740.363400841 | 18740.363400841 | 0.0e+00 | 5.3e-15 | 20740.4 |
| `fleet/local/model.py` | `bd365ca3789e` | 2972 | 2972 | 18244.678060526 | 18244.678060526 | 0.0e+00 | 7.1e-15 | 21216.7 |
| `fleet/local/model_ldm.py` | `d71be0c5d138` | 4147 | 4147 | 18287.812545158 | 18287.812545158 | 0.0e+00 | 5.3e-15 | 22434.8 |
| `fleet/local/model_v1.py` | `5188a5fe6bb9` | 5642 | 5642 | 19110.018576650 | 19110.018576650 | 3.6e-12 | 7.1e-15 | 24752.0 |
| `fleet/macro/model.py` | `b237fb76dde9` | 2499 | 2499 | 18533.787969828 | 18533.787969828 | 0.0e+00 | 7.1e-15 | 21032.8 |
| `fleet/macro/model_global12.py` | `479cba5857e3` | 2385 | 2385 | 27902.515309837 | 27902.515309837 | 3.6e-12 | 7.1e-15 | 30287.5 |
| `fleet/macro/model_global6.py` | `0f42f3ce1503` | 1910 | 1910 | 29341.777711392 | 29341.777711392 | 7.3e-12 | 5.3e-15 | 31251.8 |
| `fleet/macro/model_local_nokinks.py` | `ffb8661c8114` | 2213 | 2213 | 18948.857683089 | 18948.857683089 | 3.6e-12 | 7.1e-15 | 21161.9 |
| `fleet/mix/model.py` | `d9a6e08cf8e8` | 2480 | 2480 | 18384.158675971 | 18384.158675971 | 0.0e+00 | 7.1e-15 | 20864.2 |
| `fleet/mix/model_avg2.py` | `ae8974b770f9` | 4463 | 4463 | 18157.295483037 | 18157.295483037 | 0.0e+00 | 5.3e-15 | 22620.3 |
| `fleet/mix/model_mix2.py` | `ad8d0c989a23` | 4407 | 4407 | 18124.860912475 | 18124.860912475 | 3.6e-12 | 5.3e-15 | 22531.9 |
| `fleet/order/model.py` | `89d3a72bc2ca` | 3943 | 3943 | 20938.456746989 | 20938.456746989 | 3.6e-12 | 7.1e-15 | 24881.5 |
| `fleet/order/model_v1.py` | `a3b20cea350b` | 4897 | 4897 | 23620.664772729 | 23620.664772729 | 0.0e+00 | 7.1e-15 | 28517.7 |
| `fleet/order/model_v4.py` | `7f596b49a249` | 4643 | 4643 | 21164.706194125 | 21164.706194125 | 0.0e+00 | 7.1e-15 | 25807.7 |
| `fleet/order/model_v8.py` | `89d3a72bc2ca` | 3943 | 3943 | 20938.456746989 | 20938.456746989 | 3.6e-12 | 7.1e-15 | 24881.5 |
| `fleet/shell/model.py` | `f14fe557f6cb` | 4378 | 4378 | 20281.069335925 | 20281.069335925 | 0.0e+00 | 7.1e-15 | 24659.1 |
| `fleet/shell/model_fit_shell.py` | `f52034111c4d` | 4135 | 4135 | 25531.972278440 | 25531.972278440 | 0.0e+00 | 7.1e-15 | 29667.0 |
| `fleet/symmetry/model.py` | `97fb0df95cec` | 3441 | 3441 | 20857.564764674 | 20857.564764674 | 7.3e-12 | 7.1e-15 | 24298.6 |
| `fleet/symmetry/model_mirror.py` | `d63aeb306cd1` | 3974 | 3974 | 20530.565611294 | 20530.565611294 | 0.0e+00 | 7.1e-15 | 24504.6 |
| `fleet/symmetry/model_mirrorfit.py` | `22877a6c158b` | 5753 | 5753 | 21432.598014065 | 21432.598014065 | 0.0e+00 | 5.3e-15 | 27185.6 |

Scored on 2026-12-17 at 07:19 UTC. `audit_flags` is empty for every file.

### What the first scorer gets wrong

1. **A submission can change the score formula through `math`.** The submission is handed
   the same `math` module the first scorer computes with, and module attributes can be
   assigned. The test model

   ```python
   import math
   math.pi = 1e-300
   def predict(Z, N, sigma, known):
       return 2e4, 6e4
   ```

   gets `data_bits` = -1,231,507.4 from the first scorer (total -1,231,147.4). The same
   predictor without the second line gets 40,736.7. `math.pi = 3.0` gives 40,652.1, and
   replacing `math.log` by a function that adds 50 gives -5,728.4. No name or attribute
   on the printed lists is involved. `check2.py` is not affected: it gives 40,736.7 for
   the first and third of these and 40,736.8 for the second (that test model also adds
   `math.pi` to its mean). It binds the functions it needs from `math` before any
   submission code runs, and reports `math module modified: pi` in `audit_flags`. The first version of `check2.py` for v2
   had the same fault for `math.log` and was fixed.
   Proposed rule: "`math`, as a submission sees it, is a private copy of the module."
2. **A free string can make a legal file fail.** `try: x = 1` / `finally: "text"` is
   refused with `ValueError: Try has neither except handlers nor finalbody`: the string
   is deleted and the `finally` block is left empty. In every other block tested (function,
   class, `if`, `else`, `for`, `while`, `try`, `except`) the first scorer copes. `check2.py`
   puts `pass` where a deletion would leave a block empty, and scores the file (283 program
   bits with the uniform predictor).
3. **`known` is not read-only against a class with `__eq__`.** `known == obj` hands
   `obj.__eq__` the dictionary behind the mapping, and that dictionary can be written to.
   This holds for both scorers (both pass a `mappingproxy`, and both let a class define
   `__eq__`, because definition names are not checked). It exposes only masses already
   decoded, and no test changed a score with it. Proposed: pass a view of a copy, or refuse
   definitions of `__eq__` and `__ror__`.
4. **`check.py` on its own does not check determinism.** A test model whose prediction
   depends on set order of strings is scored without complaint. RULES.md gives the double
   run to the leaderboard, so this is as written. `check2.py --twice` does the double run
   and refuses that model.

### The "Not allowed" section: what each scorer enforces

| Rule | First scorer | check2.py | Same? |
|---|---|---|---|
| Imports: only `math`, `numpy`, `numpy.linalg`; no `import *` | Static check of every import statement | Same check | Yes |
| Names in `from M import x` | Refused if x falls under the attribute rule (`from math import __spec__`, `from numpy import open`) | Same | Yes |
| `numpy` is a fixed list | A plain namespace holding the listed names, plus `empty`, `empty_like` (zeros) and `linalg` | Same object type, same names: all 194 listed names present, 80 unlisted names tried and absent in both | Yes |
| Names starting with `__`, and the printed names | Checked on names used in expressions and as assignment targets only | Same | Yes |
| Attribute prefixes and printed attributes | Checked on every attribute access | Same | Yes |
| `with`, `match`, `type`, `async`, `except*` | Refused | Refused | Yes |
| Builtins and exception classes | The printed ones; anything else raises NameError | Same | Yes |
| numpy loading its own helper modules at run time | Succeeds | Succeeds (any `numpy.` module) | Yes on every test |
| Other run-time imports (Python loads `typing` for `class K[T]`) | ImportError | ImportError | Yes |
| Changing `math` | Possible, and it changes the score | Possible, cannot change the score, reported in `audit_flags` | **No** |
| Determinism | Not checked by `check.py` | Not checked by default; `--twice` checks | Same by default |
| 600 seconds | Not tested | Repeating alarm, and the elapsed time is checked again after the run | Unknown |
| Files, processes, network | Only through the lists above | Same lists; in addition, such events are reported in `audit_flags` (never refused) | Reporting differs |

### Remaining ambiguities in the v2 text

| # | Rule text | Reading in check2.py | What the first scorer does | Proposed wording |
|---|---|---|---|---|
| 1 | "the second is a list of pairs exactly when it is a tuple or list" | First reading: each pair is a tuple or list of two, as triples must be. Changed to match | Any iterable of two is unpacked: `'19'` is w = 1, s = 9; `range(1, 3)`, an array or a two-key dict also pass. A triple must be a tuple or list | "Each pair must itself be a tuple or list of two" (and check it), or "any iterable of two" |
| 2 | "the checker deletes it before the program runs" | Where that leaves a block empty, `pass` takes its place | Same, except an emptied `finally` block (fault 2 above) | Add: "Where this would leave a block empty, the checker puts `pass` there." |
| 3 | "a fixed list of numeric functions and nothing else (list below)" | `empty`, `empty_like` and `linalg` exist although the printed list has none of them | Same | Add `empty empty_like linalg` to the printed list |
| 4 | (nothing on what kind of object `numpy` is) | A plain namespace; `np.zeros = 5`, `np.mine = 5` and `del np.zeros` work and change only the submission's own view | Same | Add: "It is a plain namespace; assigning to it affects only the submission." |
| 5 | "Imports: only `math` ..." (nothing on what `math` is) | The real module, as in the first scorer; the scorer protects itself | The real module, unprotected (fault 1 above) | "`math` is a private copy of the module." |
| 6 | "Variable names that start with `__`, and these names" | Only names used in expressions or as assignment targets. Parameter, function, class, keyword, alias, `global` and handler names are not checked | Same: `def f(type, open)`, `def __eq__(self, o)`, `import math as getattr` all pass | Say which positions are checked; or check all, with an exception for method names such as `__init__` |
| 7 | "Attributes that start with ..." | Names imported with `from` are held to the same rule | Same | Add: "The same holds for names imported with `from`." |
| 8 | "`known` is a read-only mapping" | One live `mappingproxy`, the same object at every call | Same (and see fault 3) | Add: "The same object is passed at every call." |
| 9 | "for the bits spent on each nuclide" | For a mixture with several means, `mu_keV`, `rms_keV` and `median_abs_keV` use the weighted mean of the means | Same | Say so in the Run paragraph |
| 10 | "`8 * len(name.encode('utf-8'))`" | The name as `ast` reports it, after Python's NFKC normalisation: a file that writes `ﬁx` (ligature) and `fix` has one identifier of 3 bytes | Same | "name is the identifier as `ast` reports it" |
| 11 | "The statements `with`, `match`, ..." | A generic class (`class K[T]`) passes the static check and then fails at run time, because Python imports `typing` for it | Same: `ImportError: import not allowed: typing` | Add generic classes to the list, or let that import through |
| 12 | "finish within 600 seconds" | Refused when the limit passes, even if the submission catches the exception | Not tested | Say what happens to a file that catches the time-out |
| 13 | "prints one JSON object" | A `worst` key (the costliest nuclide) is printed although the rules do not mention it | Prints it | List the keys |

### How the comparison was made

- 311 new test models, each aimed at one changed sentence: 18 on the spelling charge, 51
  on the return forms, 16 on deleted strings, 85 on attribute prefixes and `from` imports,
  128 on the numpy and `math` objects and the import hook, 13 on the rest.
- The 496 test models of the v1 comparison, run again.
- Both ban lists recovered from each scorer by trying every public builtin name and about
  1,100 attribute names, one refusal at a time.
- Every model file present, scored by both.

## Part 2: rules v1 (the earlier report, kept as written)

`check2.py` in this folder is a second scorer written from `RULES.md` alone. The first
scorer, `checker/check.py`, was never opened. It was only run as a program on small test
models, and its printed answers were compared with those of `check2.py`.

### Result

After alignment the two scorers give the same `program_bits` (exactly) and the same
`data_bits` (to 11 decimal places; per nuclide to 13) on all nine models below, and the
same verdict on 495 of 496 small test models. The one exception is a test model that is
nondeterministic on purpose (see ambiguity 17).

The first version of `check2.py`, written before any comparison, already agreed on the
three example models. It disagreed with the first scorer on 91 of the first 480 test
models. Every one of those 91 traces to a sentence of `RULES.md` listed below.

### Comparison table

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

### Ambiguities in RULES.md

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

### Gaps found while probing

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

### Data checks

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

### How the comparison was made

496 small models were written, each isolating one sentence of the rules: 109 on program
cost and imports, 103 on the return value, `order` and `known`, 268 on bans, statements and
numpy imports, 16 on leftovers. Each was scored by both programs, and `program_bits`, the
per-nuclide bits, `mu` and whether the file was refused were compared. Of the 158 test models that both scorers refuse, 154 get the same error text (first 90 characters compared); the other 4 differ only in wording.
