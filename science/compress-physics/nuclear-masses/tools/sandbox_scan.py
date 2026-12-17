#!/usr/bin/env python3
"""Search for dangerous objects a submission could reach by attribute access alone.

    python3 tools/sandbox_scan.py [depth]

Starts from everything the checker hands a submission (the numpy namespace, `math`, the
builtins, and typical values such as arrays, scalars, generators and exceptions) and follows
every attribute name the static rules permit, to the given depth (default 6).  It reports any
module, file object, frame, code object, traceback or dangerous builtin it can reach.
A clean scan is evidence, not proof: it does not call methods.
"""
import builtins
import collections
import io
import math
import os
import sys
import types

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "checker"))
import check  # noqa: E402

DEPTH = int(sys.argv[1]) if len(sys.argv) > 1 else 6
proxy = check._numpy_proxy()
math_proxy = check._math_proxy()
import numpy  # noqa: E402

DANGER = {getattr(builtins, k) for k in (
    "open", "exec", "eval", "compile", "__import__", "getattr", "setattr", "delattr",
    "globals", "locals", "vars", "input", "breakpoint", "memoryview")}
BAD_TYPES = (types.ModuleType, types.FrameType, types.CodeType, types.TracebackType,
             io.IOBase)


def allowed(name):
    return not (name.startswith(check.FORBIDDEN_ATTR_PREFIXES) or name in check.FORBIDDEN_ATTRS)


def gen():
    yield 1


class K:
    def m(self):
        return 1


def errs():
    out = []
    for f in (lambda: {}[0], lambda: 1 / 0, lambda: [][1], lambda: int("x"), lambda: undefined_name,
              lambda: (1).nope, lambda: numpy.linalg.inv(numpy.zeros((2, 2))),
              lambda: numpy.zeros(2) @ numpy.zeros(3), lambda: math.sqrt(-1)):
        try:
            f()
        except Exception as e:
            out.append(e)
    return out


a = numpy.arange(6.0).reshape(2, 3)
seeds = {"np": proxy, "np.linalg": proxy.linalg, "math": math_proxy}
for k in check.SAFE_BUILTINS:
    if hasattr(builtins, k):
        seeds["builtin " + k] = getattr(builtins, k)
samples = {
    "ndarray": a, "int array": numpy.arange(3), "bool array": a > 1,
    "object array": numpy.array([1, "a", None], dtype=object), "0-d array": numpy.array(1.0),
    "float64": numpy.float64(1.5), "int64": numpy.int64(3), "bool_": numpy.bool_(True),
    "dtype": a.dtype, "flat": a.flat, "lstsq result": numpy.linalg.lstsq(a.T @ a, a[0], rcond=None),
    "svd result": numpy.linalg.svd(a), "eigh result": numpy.linalg.eigh(a.T @ a),
    "qr result": numpy.linalg.qr(a), "slogdet result": numpy.linalg.slogdet(a.T @ a),
    "unique": numpy.unique(a), "nonzero": numpy.nonzero(a), "finfo-like": numpy.float64,
    "generator": gen(), "genexp": (i for i in range(3)), "function": gen, "lambda": lambda: 0,
    "class": K, "instance": K(), "bound method": K().m, "builtin method": [].append,
    "mappingproxy": types.MappingProxyType({(1, 1): 2.0}), "dict": {1: 2}, "dict keys": {}.keys(),
    "dict items": {}.items(), "str": "s", "bytes": b"b", "int": 1, "float": 1.5, "complex": 1j,
    "tuple": (1,), "list": [1], "set": {1}, "frozenset": frozenset(), "range": range(3),
    "slice": slice(1), "enumerate": enumerate([]), "zip": zip(), "map": map(abs, []),
    "filter": filter(None, []), "reversed": reversed([]), "None": None, "Ellipsis": ...,
    "NotImplemented": NotImplemented, "ufunc": numpy.add, "ufunc method": numpy.add.reduce,
}
for i, e in enumerate(errs()):
    samples["exception %s" % type(e).__name__] = e
seeds.update(samples)

# Breadth first, so that every object is first met at its smallest depth, and every visited
# object is kept alive, so that no identity is reused by a later object and skipped.
seen, keep, found = set(), [], []
frontier = collections.deque((k, v, 0) for k, v in seeds.items())
while frontier:
    path, obj, d = frontier.popleft()
    if id(obj) in seen:
        continue
    seen.add(id(obj))
    keep.append(obj)
    if d > 0:
        if isinstance(obj, BAD_TYPES):
            found.append((path, type(obj).__name__, getattr(obj, "__name__", "")))
            continue
        try:
            if obj in DANGER:
                found.append((path, "builtin", getattr(obj, "__name__", "")))
                continue
        except Exception:
            pass
    if d >= DEPTH:
        continue
    try:
        names = dir(obj)
    except Exception:
        continue
    for name in names:
        if not allowed(name):
            continue
        try:
            val = getattr(obj, name)
        except Exception:
            continue
        frontier.append((path + "." + name, val, d + 1))

print("objects visited: %d, depth %d" % (len(seen), DEPTH))
if found:
    print("REACHABLE (%d):" % len(found))
    for path, kind, name in sorted(found)[:60]:
        print("  %s -> %s %s" % (path, kind, name))
    sys.exit(1)
print("nothing dangerous reachable by attribute access")
