#!/usr/bin/env python3
"""Description-length checker for the nuclear mass table.  Rules: ../RULES.md (v1).

    python3 check.py path/to/model.py [--detail out.csv]

Prints one JSON object.  total_bits = program_bits + data_bits; lower is better.
"""
import ast
import csv
import decimal
import io
import json
import math
import os
import sys
import time
import types

RULES_VERSION = "1"
NODE_BITS = 5
MAX_COMPONENTS = 8
TIME_LIMIT_S = 600.0
HERE = os.path.dirname(os.path.abspath(__file__))
DATA = os.path.join(HERE, "..", "data", "ame2020_gs.csv")

ALLOWED_MODULES = {"math", "numpy", "numpy.linalg"}
FORBIDDEN_NAMES = {
    "open", "exec", "eval", "compile", "__import__", "globals", "locals", "vars",
    "getattr", "setattr", "delattr", "hasattr", "input", "breakpoint", "help", "dir",
    "type", "object", "super", "memoryview", "bytearray", "bytes", "classmethod",
    "staticmethod", "property", "exit", "quit", "id", "callable", "iter", "next",
}
FORBIDDEN_ATTRS = {
    "format", "format_map", "load", "loads", "save", "savez", "savez_compressed",
    "savetxt", "loadtxt", "genfromtxt", "fromfile", "tofile", "memmap", "fromregex",
    "DataSource", "ctypeslib", "ctypes", "lib", "testing", "f2py", "distutils",
    "random", "frombuffer", "dump", "dumps", "tobytes", "tostring", "as_strided",
    "stride_tricks", "getbuffer", "fromstring", "fromiter", "info", "source",
    "lookfor", "show_config", "errstate", "seterr", "seterrcall", "byte_bounds",
    "gi_frame", "f_globals", "f_locals", "f_back", "tb_frame", "cr_frame",
}
SAFE_BUILTINS = [
    "abs", "all", "any", "bool", "dict", "divmod", "enumerate", "filter", "float",
    "frozenset", "int", "isinstance", "len", "list", "map", "max", "min", "pow",
    "range", "reversed", "round", "set", "slice", "sorted", "str", "sum", "tuple",
    "zip", "True", "False", "None", "ArithmeticError", "Exception",
    "FloatingPointError", "IndexError", "KeyError", "OverflowError", "ValueError",
    "ZeroDivisionError", "TypeError", "StopIteration",
]


class RuleError(Exception):
    pass


# ----------------------------------------------------------------- program length
def _int_bits(n):
    return 2 * abs(int(n)).bit_length() + 2


def _float_bits(text, value):
    try:
        d = decimal.Decimal(text.replace("_", ""))
    except (decimal.InvalidOperation, ValueError):
        d = decimal.Decimal(repr(value))
    _, digits, exp = d.as_tuple()
    if not isinstance(exp, int):  # inf / nan literals do not exist in source
        raise RuleError("non-finite float literal")
    return math.ceil(max(1, len(digits)) * math.log2(10)) + _int_bits(exp) + 1


def _identifiers(tree):
    ids = set()
    for n in ast.walk(tree):
        if isinstance(n, ast.Name):
            ids.add(n.id)
        elif isinstance(n, ast.Attribute):
            ids.add(n.attr)
        elif isinstance(n, ast.arg):
            ids.add(n.arg)
        elif isinstance(n, (ast.FunctionDef, ast.AsyncFunctionDef, ast.ClassDef)):
            ids.add(n.name)
        elif isinstance(n, ast.keyword) and n.arg:
            ids.add(n.arg)
        elif isinstance(n, ast.alias):
            ids.add(n.name)
            if n.asname:
                ids.add(n.asname)
        elif isinstance(n, (ast.Global, ast.Nonlocal)):
            ids.update(n.names)
        elif isinstance(n, ast.ExceptHandler) and n.name:
            ids.add(n.name)
    return ids


def _is_docstring(stmt):
    return (isinstance(stmt, ast.Expr) and isinstance(stmt.value, ast.Constant)
            and isinstance(stmt.value.value, str))


def _nodes(node):
    """All AST nodes except bare string statements (free comments) and expr contexts."""
    if isinstance(node, ast.expr_context):
        return
    yield node
    for child in ast.iter_child_nodes(node):
        if _is_docstring(child):
            continue
        yield from _nodes(child)


def program_bits(src):
    tree = ast.parse(src)
    id_bits = max(1, math.ceil(math.log2(max(2, len(_identifiers(tree))))))
    total = 0
    for n in _nodes(tree):
        total += NODE_BITS
        if isinstance(n, (ast.Name, ast.Attribute, ast.arg, ast.FunctionDef,
                          ast.AsyncFunctionDef, ast.ClassDef)):
            total += id_bits
        elif isinstance(n, ast.keyword) and n.arg:
            total += id_bits
        elif isinstance(n, ast.alias):
            total += id_bits * (2 if n.asname else 1)
        elif isinstance(n, (ast.Global, ast.Nonlocal)):
            total += id_bits * len(n.names)
        elif isinstance(n, ast.ExceptHandler) and n.name:
            total += id_bits
        elif isinstance(n, ast.Constant):
            v = n.value
            if v is None or v is Ellipsis or isinstance(v, bool):
                total += 1
            elif isinstance(v, int):
                total += _int_bits(v)
            elif isinstance(v, float):
                total += _float_bits(ast.get_source_segment(src, n) or repr(v), v)
            elif isinstance(v, str):
                total += 8 * len(v.encode("utf-8")) + 8
            else:
                raise RuleError("constant type not allowed: %s" % type(v).__name__)
    return total


# ----------------------------------------------------------------- static rules
def static_check(src):
    tree = ast.parse(src)
    for n in ast.walk(tree):
        if isinstance(n, ast.Import):
            for a in n.names:
                if a.name not in ALLOWED_MODULES:
                    raise RuleError("import not allowed: " + a.name)
        elif isinstance(n, ast.ImportFrom):
            if n.level or n.module not in ALLOWED_MODULES:
                raise RuleError("import not allowed: %s" % n.module)
            for a in n.names:
                if a.name == "*" or a.name.startswith("_") or a.name in FORBIDDEN_ATTRS:
                    raise RuleError("import not allowed: " + a.name)
        elif isinstance(n, ast.Name):
            if n.id in FORBIDDEN_NAMES or n.id.startswith("__"):
                raise RuleError("name not allowed: " + n.id)
        elif isinstance(n, ast.Attribute):
            if n.attr.startswith("_") or n.attr in FORBIDDEN_ATTRS:
                raise RuleError("attribute not allowed: " + n.attr)
        elif isinstance(n, (ast.AsyncFunctionDef, ast.Await, ast.Yield, ast.YieldFrom,
                            ast.With, ast.AsyncWith, ast.AsyncFor, ast.Try, ast.Raise,
                            ast.Delete, ast.Global, ast.Nonlocal, ast.ClassDef,
                            ast.Lambda)):
            pass  # allowed constructs are whatever is left after the two bans below
        if isinstance(n, (ast.AsyncFunctionDef, ast.Await, ast.AsyncWith, ast.AsyncFor,
                          ast.With)):
            raise RuleError("construct not allowed: " + type(n).__name__)
        if type(n).__name__ in ("TryStar", "Match", "TypeAlias"):
            raise RuleError("construct not allowed: " + type(n).__name__)
        if isinstance(n, ast.Constant) and isinstance(n.value, (bytes, complex)):
            raise RuleError("constant type not allowed")


def _restricted_import(name, globals=None, locals=None, fromlist=(), level=0):
    if level or name not in ALLOWED_MODULES:
        raise ImportError("import not allowed: " + name)
    return __import__(name, globals, locals, fromlist, level)


def load_model(src, path):
    import builtins
    safe = {k: getattr(builtins, k) for k in SAFE_BUILTINS if hasattr(builtins, k)}
    safe["__import__"] = _restricted_import
    safe["__build_class__"] = builtins.__build_class__
    safe["print"] = lambda *a, **k: None
    mod = types.ModuleType("model")
    mod.__dict__["__builtins__"] = safe
    exec(compile(src, path, "exec"), mod.__dict__)
    return mod


# ----------------------------------------------------------------- data code length
def load_data(path=DATA):
    rows = []
    with open(path, newline="") as fh:
        for r in csv.DictReader(fh):
            rows.append((int(r["Z"]), int(r["N"]), float(r["mass_excess_keV"]),
                         float(r["sigma_keV"])))
    return rows


def _components(out):
    if not isinstance(out, (tuple, list)) or len(out) != 2:
        raise RuleError("predict must return (mu, s) or (mu, [(w, s), ...])")
    mu, spec = out
    mu = float(mu)
    if isinstance(spec, (tuple, list)):
        comps = [(float(w), float(s)) for w, s in spec]
    else:
        comps = [(1.0, float(spec))]
    if not comps or len(comps) > MAX_COMPONENTS:
        raise RuleError("1 to %d mixture components" % MAX_COMPONENTS)
    if not math.isfinite(mu):
        raise RuleError("mu is not finite")
    for w, s in comps:
        if not (math.isfinite(w) and w > 0 and math.isfinite(s) and s >= 0):
            raise RuleError("weights must be > 0 and scales >= 0, all finite")
    wsum = sum(w for w, _ in comps)
    return mu, [(w / wsum, s) for w, s in comps]


def bits_for(x, sigma, mu, comps):
    """-log2( q(x) * sigma ), q = sum_k w_k Normal(x; mu, s_k^2 + sigma^2)."""
    logs = []
    for w, s in comps:
        var = s * s + sigma * sigma
        logs.append(math.log(w) - 0.5 * math.log(2 * math.pi * var)
                    - (x - mu) ** 2 / (2 * var))
    m = max(logs)
    lq = m + math.log(sum(math.exp(v - m) for v in logs))
    return -(lq + math.log(sigma)) / math.log(2)


def score(model_path, detail=None, data_path=DATA):
    with open(model_path, encoding="utf-8") as fh:
        src = fh.read()
    static_check(src)
    pbits = program_bits(src)
    rows = load_data(data_path)
    n = len(rows)
    t0 = time.time()
    mod = load_model(src, model_path)
    if not hasattr(mod, "predict"):
        raise RuleError("model must define predict(Z, N, sigma, known)")
    side = [(z, nn, sg) for z, nn, _, sg in rows]
    if hasattr(mod, "order"):
        perm = [int(i) for i in mod.order(list(side))]
        if sorted(perm) != list(range(n)):
            raise RuleError("order() must return a permutation of range(n)")
    else:
        perm = list(range(n))
    known = {}
    view = types.MappingProxyType(known)
    dbits = 0.0
    sq = 0.0
    absres = []
    out_rows = []
    for i in perm:
        z, nn, x, sg = rows[i]
        mu, comps = _components(mod.predict(z, nn, sg, view))
        b = bits_for(x, sg, mu, comps)
        if not math.isfinite(b):
            raise RuleError("non-finite code length at Z=%d N=%d" % (z, nn))
        dbits += b
        sq += (x - mu) ** 2
        absres.append(abs(x - mu))
        if detail:
            out_rows.append((z, nn, x, sg, mu, b))
        known[(z, nn)] = x
        if time.time() - t0 > TIME_LIMIT_S:
            raise RuleError("time limit exceeded")
    if detail:
        with open(detail, "w", newline="") as fh:
            w = csv.writer(fh)
            w.writerow(["Z", "N", "mass_excess_keV", "sigma_keV", "mu_keV", "bits"])
            w.writerows(out_rows)
    absres.sort()
    return {
        "rules": RULES_VERSION,
        "model": os.path.relpath(model_path),
        "n": n,
        "program_bits": pbits,
        "data_bits": round(dbits, 1),
        "total_bits": round(pbits + dbits, 1),
        "data_bits_per_nuclide": round(dbits / n, 3),
        "rms_keV": round(math.sqrt(sq / n), 1),
        "median_abs_keV": round(absres[n // 2], 1),
        "seconds": round(time.time() - t0, 1),
    }


def main(argv):
    if len(argv) < 2:
        print(__doc__)
        return 2
    detail = argv[argv.index("--detail") + 1] if "--detail" in argv else None
    try:
        res = score(argv[1], detail)
    except RuleError as e:
        print(json.dumps({"model": argv[1], "error": "rule: %s" % e}))
        return 1
    except Exception as e:  # model crashed
        print(json.dumps({"model": argv[1], "error": "%s: %s" % (type(e).__name__, e)}))
        return 1
    print(json.dumps(res))
    return 0


if __name__ == "__main__":
    os.environ.setdefault("OMP_NUM_THREADS", "1")
    sys.exit(main(sys.argv))
