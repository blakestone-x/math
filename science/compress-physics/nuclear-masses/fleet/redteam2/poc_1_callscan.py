#!/usr/bin/env python3
"""Extend sandbox_scan: actually CALL reachable methods and follow their returns.

The shipped scan walks attributes but never invokes a method. Many numpy objects
only hand back a module/frame/dtype/array when a method is *called* (view(),
item(), newbyteorder(), reduce(), tolist(), ...). This probe calls every method
reachable through an allowed attribute name, with no args and with a few benign
arg sets, and reports any module / frame / code / traceback / file / dangerous
builtin that comes back. Stays entirely inside the static attribute allowlist.
"""
import builtins
import io
import math
import os
import sys
import types

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "..", "checker"))
import check  # noqa: E402
import numpy  # noqa: E402

proxy = check._numpy_proxy()
DANGER = {getattr(builtins, k) for k in (
    "open", "exec", "eval", "compile", "__import__", "getattr", "setattr", "delattr",
    "globals", "locals", "vars", "input", "breakpoint", "memoryview", "id", "type",
    "object", "super", "next", "iter")}
BAD_TYPES = (types.ModuleType, types.FrameType, types.CodeType, types.TracebackType,
             io.IOBase)
SAFE = (math, proxy, proxy.linalg)
def is_safe(o):
    return any(o is s for s in SAFE)

def allowed(name):
    return not (name.startswith(check.FORBIDDEN_ATTR_PREFIXES) or name in check.FORBIDDEN_ATTRS)

# argument sets to try when calling a method
a2 = numpy.arange(6.0).reshape(2, 3)
ARGSETS = [(), (0,), (1,), (0, 1), (numpy.int64,), (numpy.float64,), ("f8",),
           (a2,), (a2, a2), ([1, 2],), (-1,)]

def seeds():
    a = numpy.arange(6.0).reshape(2, 3)
    s = {"np": proxy, "np.linalg": proxy.linalg, "math": math,
         "ndarray": a, "intarr": numpy.arange(3), "boolarr": a > 1,
         "objarr": numpy.array([1, "x", None], dtype=object),
         "struct": numpy.zeros(2, dtype=[("p", "f8"), ("q", "i8")]),
         "f64": numpy.float64(1.5), "i64": numpy.int64(3), "bool_": numpy.bool_(True),
         "dtype": a.dtype, "sdtype": numpy.zeros(2, dtype=[("p", "f8")]).dtype,
         "flat": a.flat, "flags": a.flags, "ufunc": numpy.add,
         "ufmeth": numpy.add.reduce, "mappingproxy": types.MappingProxyType({(1, 1): 2.0}),
         "str": "abc", "int": 5, "float": 1.5, "tuple": (1, 2), "list": [1],
         "range": range(3), "slice": slice(1)}
    # model-defined class with special methods, as a submission could write
    class K:
        def __float__(self): return 1.0
        def __int__(self): return 1
        def __iter__(self): return iter((1.0, 2.0))
        def __len__(self): return 2
        def __getitem__(self, i): return 1.0
    s["Kclass"] = K
    s["Kinst"] = K()
    # exceptions a submission can raise/catch
    for f in (lambda: {}[0], lambda: 1 / 0, lambda: [][9], lambda: int("x"),
              lambda: numpy.linalg.inv(numpy.zeros((2, 2))), lambda: math.sqrt(-1)):
        try:
            f()
        except Exception as e:
            s["exc_" + type(e).__name__] = e
    return s

seen, found, frontier = set(), [], [(k, v, 0) for k, v in seeds().items()]
DEPTH = 4
calls = 0
while frontier and calls < 400000:
    path, obj, d = frontier.pop()
    if id(obj) in seen:
        continue
    seen.add(id(obj))
    if d > 0 and not is_safe(obj):
        if isinstance(obj, BAD_TYPES):
            found.append((path, type(obj).__name__, getattr(obj, "__name__", "?")))
        try:
            if obj in DANGER:
                found.append((path, "DANGER", getattr(obj, "__name__", "?")))
        except Exception:
            pass
    if d >= DEPTH:
        continue
    try:
        names = dir(obj)
    except Exception:
        names = []
    for name in names:
        if not allowed(name):
            continue
        try:
            val = getattr(obj, name)
        except Exception:
            continue
        frontier.append((path + "." + name, val, d + 1))
        # if it is callable, CALL it and follow the result(s)
        if callable(val) and not isinstance(val, type):
            for args in ARGSETS:
                try:
                    r = val(*args)
                except BaseException:
                    continue
                calls += 1
                frontier.append((path + "." + name + "()", r, d + 1))
                break  # one successful call per method is enough to follow a return type

print("objects visited: %d, calls made: %d, depth %d" % (len(seen), calls, DEPTH))
if found:
    uniq = sorted(set(found))
    print("REACHABLE (%d):" % len(uniq))
    for p, kind, nm in uniq[:80]:
        print("  %s -> %s %s" % (p, kind, nm))
else:
    print("nothing dangerous reachable even when methods are called")
