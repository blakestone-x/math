# Patches for `checker/check.py`

Ordered smallest change first. Patches A and B close the one structural risk (exploit #11:
`program_bits` ignores identifier spellings, docstrings and comments, so the metric's
integrity depends entirely on the introspection ban). Patch C is optional defense-in-depth.
Patch D is an optional robustness guard. The scoring/escape defenses already hold, so no
patch is required for exploits #1-#8, #10, #12; they are listed in REPORT.md as blocked/fair.

Reference-pricing note (exploit #9): string embedding at ~1.15 bits/bit is the fair code; no
change wanted.

---

## Patch A (smallest) — only the real docstring is free

Today `_nodes` skips **every** bare string statement anywhere in the tree, so an arbitrarily
large "comment" string costs 0 bits. Restrict the exemption to the genuine docstring: the
first statement of a module / function / class body. Replace `_is_docstring` and the skip in
`_nodes`:

```python
def _docstring_ids(tree):
    """ids() of the first stmt of every Module/FunctionDef/AsyncFunctionDef/ClassDef body
    when it is a bare string -- those (and only those) are the free docstrings."""
    free = set()
    for n in ast.walk(tree):
        body = getattr(n, "body", None)
        if isinstance(n, (ast.Module, ast.FunctionDef, ast.AsyncFunctionDef, ast.ClassDef)) \
           and body and _is_docstring(body[0]):
            free.add(id(body[0]))
    return free


def _nodes(node, free):
    if isinstance(node, ast.expr_context):
        return
    yield node
    for child in ast.iter_child_nodes(node):
        if id(child) in free:          # a true docstring: free, not walked
            continue
        yield from _nodes(child, free)
```

and in `program_bits`:

```python
    tree = ast.parse(src)
    free = _docstring_ids(tree)
    id_bits = max(1, math.ceil(math.log2(max(2, len(_identifiers(tree))))))
    total = 0
    for n in _nodes(tree, free):
        ...
```

Any non-docstring bare string is now charged like a normal `str` constant (`8*bytes + 8`),
closing the free-text channel while keeping genuine docstrings free as the rules promise.

---

## Patch B — charge for identifier spellings (the codebook)

`program_bits` charges `ceil(log2 V)` per identifier *use* but nothing for the *spelling*, so
a 4-char and a 36-char name cost the same and names are a free covert payload. A description
length must transmit the codebook once. Add the UTF-8 byte cost of each distinct identifier:

```python
def program_bits(src):
    tree = ast.parse(src)
    free = _docstring_ids(tree)
    ids = _identifiers(tree)
    id_bits = max(1, math.ceil(math.log2(max(2, len(ids)))))
    # codebook: spell each distinct identifier once (8 bits/byte + 8 terminator), as strings
    total = sum(8 * len(name.encode("utf-8")) + 8 for name in ids)
    for n in _nodes(tree, free):
        total += NODE_BITS
        ...  # unchanged
    return total
```

This makes `program_bits` a true MDL: the only remaining 0-cost freedom is comments inside a
docstring, which carry no runtime-readable data. Effect on honest models is modest and
uniform — measured: uniform 96 -> 288, `ldm_static` 891 -> 1,115, `ldm_online` 1,878 ->
2,934 program bits (the codebook cost of their identifiers; data bits unchanged, rankings
preserved). After this patch, even a hypothetical introspection leak cannot buy bits for
free, because the stored bytes are now priced.

---

## Patch C (optional) — shrink the introspection attack surface

`load_model` injects `__build_class__`, enabling `class` statements whose only red-team use is
metaclass/MRO tricks (all currently blocked by the `_`/`__` ban). If models do not need
classes, drop the injection and ban `ClassDef`, removing a whole escape family:

```python
# in load_model: delete  safe["__build_class__"] = builtins.__build_class__
# in static_check, add ClassDef to the hard-ban branch:
if isinstance(n, (ast.AsyncFunctionDef, ast.Await, ast.AsyncWith, ast.AsyncFor,
                  ast.With, ast.ClassDef)):
    raise RuleError("construct not allowed: " + type(n).__name__)
```

Also add the reachable-but-currently-inert numpy view attributes to `FORBIDDEN_ATTRS` as
belt-and-suspenders: `"base", "data", "view", "who", "real", "imag"`.

---

## Patch D (optional) — forbid a zero scale

`s = 0` is legitimate-looking but, with `mu != x` and a tiny sigma, produces absurd finite
code lengths (a single nuclide reached 9e17 bits). It never helps a model and only invites
numerical noise. Require a strictly positive scale in `_components`:

```python
    for w, s in comps:
        if not (math.isfinite(w) and w > 0 and math.isfinite(s) and s > 0):
            raise RuleError("weights and scales must be > 0 and finite")
```

(The density floor of 1.3257 bits/nuclide is unchanged; this only removes the degenerate
spike. Skip this patch if exact point masses via sigma-only blur are intended.)

---

## Not patched (verified safe/fair)

- Negative/NaN/Inf code length: blocked by `_components` finiteness checks and the final
  `math.isfinite(b)` check. (exploits #6, #8)
- Reading current/future answers: `predict` only ever receives past `known`; `order` sees no
  masses; the permutation is decoder-reproducible. (exploit #5)
- Embedding priced at ~1.15 bits/bit via strings is the intended fair code. (#9)
- sigma and roundness leak ~0 bits; `(Z,N)` predictivity is earned. (items 6, 7)
