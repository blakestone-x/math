# Red-team report (round two): the v2 checker

Scope: attack `checker/check.py` (rules v2) along three lines — (a) sandbox
escape, (b) uncharged information about the program's own text or environment,
(c) the data side (order/known/state, the per-nuclide floor, non-determinism).
Reference floor: a perfect predictor costs `log2(sqrt(2*pi)) = 1.3257` bits/nuclide.

**Bottom line: no working undeserved-bits exploit was found.** The five v1 faults
stay fixed, the attribute-and-method-call surface is clean, the per-nuclide floor
is sound, and every input to `predict`/`order` is decoder-reproducible. One latent
hardening item (B1) is worth a cheap defensive patch. PoCs: `poc_1..4` in this folder.

## Findings

| # | Line of attack | Verdict | Bits gained | Severity |
|---|---|---|---|---|
| A1 | Reach a module/frame/file/dangerous builtin by **calling** reachable methods and following returns (the shipped scan never calls) | **blocked** | 0 | — |
| A2 | Crafted return object runs code in a checker frame via `__float__`/`__int__`/`__iter__`, reads `x`/`rows`/future masses | **blocked** | 0 | — |
| A3 | Unwrap the read-only `known` mapping to the checker's live dict | **blocked** | 0 | — |
| B1 | Sub-floor / negative cost from un-normalised mixture weights | **blocked** (latent) | 0 now | low (insurance) |
| B2 | Read own identifier spellings at run time (`NameError` text, `dict(name=0)` keys) | **works, priced** | 0 net | — |
| B3 | Free bare-string / comment storage read back at run time | **blocked** | 0 | — |
| C1 | `order()` or `known` sees a current/future mass | **blocked (fair)** | 0 | — |
| C2 | Beat the 1.3257-bit floor, or a non-finite/negative per-nuclide cost | **blocked** | 0 | — |
| C3 | Hash-seed / clock / RNG non-determinism the two-run check misses | **blocked** | 0 | — |

## Detail

**A1 — attribute + method-call surface (`poc_1_callscan.py`).** The shipped
`sandbox_scan.py` walks attributes but never invokes a method; many numpy objects
only hand back a dtype/array/scalar when a method is *called*. I extended it to
call every method reachable through an allowed attribute name (several arg sets)
and follow the returns. Depth 5: 23,784 objects, 111,943 calls, **nothing**
(module / frame / code / traceback / file / dangerous builtin) reachable. Checked
`view()`, `base`, `type`, `flags`, `flat`, `item`, `tolist`, `newbyteorder`,
ufunc `reduce`/`outer`, structured dtypes, object arrays — all lead only to
numbers, dtypes and arrays.

**A2 — crafted objects (`poc_2_crafted.py`).** `predict`'s value is inspected
with `isinstance`/`len`/`float`/unpacking and `order`'s with `int()`, so a
submission's `__float__`/`__int__`/`__iter__`/`__index__` *does* run inside the
checker's call. But every route from there to the caller's frame is rejected by
`static_check`: `import sys` (name), `__class__`/`__traceback__`/`__dict__`
(`_`-prefix), `f_back`, `gi_frame` (prefix). A static-legal crafted method sees
only module globals and its own arguments; it is never handed `x`, `rows`, or any
undecoded mass. Stateful crafted numbers are just counters, independent of `x`.

**A3 / C1 — data side (`poc_4_infochannels.py`).** `known` is a
`MappingProxyType`; its only allowed attributes are `copy/get/items/keys/values`.
`copy()` returns a fresh dict (not the checker's backing dict), and mutating it
does not touch the original — no route to checker state or to undecoded masses.
`order()` is handed `(Z, N, sigma)` triples only (no `mass_excess`), so its
permutation is reproducible by a decoder from the free side information. Fair.

**B2 / B3 — uncharged text (`poc_4_infochannels.py`).** Identifier spellings are
still readable at run time (a `NameError` message contains the name), but v2
charges `8 * len(utf-8)` per distinct identifier, so the channel is now priced:
lengthening one name by 6 bytes cost exactly 48 program bits. Bare-string
statements cost 0 program bits and are deleted before the run, and their content
is unreadable (`__doc__` is `_`-prefixed → refused). So the free-storage surface
(comments, docstrings, layout) has no run-time read path; its safety rests
entirely on the introspection ban, as in v1. **Keep that ban intact — any new
frame/code/traceback hole reopens an unbounded 0-bit channel.**

**C2 — the floor (`poc_3_floor.py`).** Each component obeys `s >= 0`, so
`var = s^2 + sigma^2 >= sigma^2` and `Normal(x; mu, var) <= 1/(sigma*sqrt(2pi))`;
with weights summing to 1, `q(x)*sigma <= 1/sqrt(2*pi)`, hence `bits >= 1.3257`.
Confirmed for `mu=x, s=0` across `sigma` in `1.3e-5 .. 1e6` (all = 1.325748) and
for 8 identical zero-scale spikes through the real path (= 1.325748).
`_components` rejects `s<0`, `w<=0`, and non-finite `w/mu/s`; the final
`math.isfinite(b)` guard refuses any non-finite cost. No sub-floor result.

**C3 — determinism.** No clock, RNG or `sys` is reachable (`random`, `time`
absent from the allowed lists; `sys` import refused). `known` iterates in decode
(insertion) order over integer-tuple keys, which is hash-seed independent. Any
seed-dependent behaviour that changed the total would be caught by the
leaderboard's two-run equality check, so it cannot yield a stable gain.

## B1 — the one hardening item (defence in depth)

`bits_for` trusts that the weights it receives already sum to 1; only
`_components` enforces that (`[(w/wsum, mu, s) ...]`). Driving `bits_for` directly
with eight `w=1` components gives **-1.67 bits** — below the floor. This is **not
reachable today** (the only caller, `score`, always passes `_components`' output),
so no attacker gains bits now. But it is the single most dangerous latent path: a
future refactor that calls `bits_for` on raw weights would open negative,
unbounded cost. Cheap insurance — renormalise inside `bits_for`:

```
 def bits_for(x, sigma, comps):
     """-log2( q(x) * sigma ), q = sum_k w_k Normal(x; mu_k, s_k^2 + sigma^2)."""
+    wsum = sum(w for w, _, _ in comps)
+    comps = [(w / wsum, mu, s) for w, mu, s in comps]   # never trust the caller
     logs = []
```

Minor: an extreme data `sigma` can underflow `var` to 0 and raise a raw
`ValueError: math domain error` (caught by the generic handler, run refused). It
is data-driven, not model-controllable (min `sigma` ~1.3e-5), so harmless;
clamping `var = max(var, tiny)` or catching it as the non-finite `RuleError`
would only improve the message.

## Tried and blocked (summary)

Class/MRO walks, exception-traceback→frame, `sys._getframe`, generator/code-object
attributes (all `_`/prefix-refused); numpy submodule leaks (fixed-function proxy);
numpy readers `loadtxt`/`frombuffer`/`fromfile`/`tobytes`/`as_strided`/`ctypes`
(FORBIDDEN_ATTRS); `.view`/`.base`/`.type`/`.flags` and called-method returns
(lead only to numbers); `str.format`/`format_map` and `%`-formatting (banned /
no attribute access); f-string attribute access (parsed and refused); object
arrays and structured dtypes; crafted special-method objects; `known` unwrap;
`order` mass access; sub-floor and non-finite costs; hash/clock/RNG
non-determinism. All blocked or fair.
