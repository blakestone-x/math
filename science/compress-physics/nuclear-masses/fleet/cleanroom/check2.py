#!/usr/bin/env python3
"""check2.py: a second, independent scorer for the nuclear-mass compression task.

Written from RULES.md alone.  The first scorer (checker/check.py) was never opened;
it was only run as a black box to compare numbers.  Every place where RULES.md left
a choice open is marked "READING" below and listed in REPORT.md.

    python3 fleet/cleanroom/check2.py path/to/model.py [--detail out.csv]

Prints one JSON object.  Keys shared with the first scorer: rules, model, n,
program_bits, data_bits, total_bits, data_bits_per_nuclide, rms_keV,
median_abs_keV, seconds.  Extra key: data_bits_unrounded.
"""
import argparse
import ast
import decimal
import json
import math
import os
import signal
import sys
import time
import types

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(HERE, os.pardir, os.pardir))
DATA = os.path.join(ROOT, "data", "ame2020_gs.csv")

NODE_BITS = 5
MAX_COMPONENTS = 8
TIME_LIMIT_S = 600
ALLOWED_MODULES = ("math", "numpy")

BUILTIN_NAMES = (
    "abs all any bool dict divmod enumerate filter float frozenset int isinstance "
    "len list map max min pow range reversed round set slice sorted str sum tuple zip"
).split()

# READING: "the common arithmetic and lookup exception classes".
EXCEPTION_CLASSES = (
    ArithmeticError, ZeroDivisionError, OverflowError, FloatingPointError,
    LookupError, KeyError, IndexError,
)

# READING: "getattr, eval and the rest of the list in checker/check.py".  The list is
# not in RULES.md, so this one was drawn up independently and then compared with the
# black box by probing (see REPORT.md).
BANNED_IDENTIFIERS = frozenset("""
getattr setattr delattr hasattr eval exec compile open input globals locals vars dir
type object super id hash memoryview breakpoint help exit quit
""".split())

BANNED_ATTRIBUTES = frozenset("""
gi_frame gi_code gi_yieldfrom cr_frame cr_code cr_await ag_frame ag_code ag_await
f_back f_locals f_globals f_builtins f_code f_trace tb_frame tb_next
co_consts co_names co_code co_varnames
format format_map
random load save savez savez_compressed loadtxt savetxt genfromtxt fromfile tofile
memmap DataSource fromregex dump ctypeslib lib testing f2py os sys io
""".split())


class Rejected(Exception):
    """The submission breaks a rule."""


# ----------------------------------------------------------------------------------
# program_bits
# ----------------------------------------------------------------------------------

def is_free_statement(node):
    """A statement that consists only of a string (a docstring, or any bare string)."""
    return (isinstance(node, ast.Expr)
            and isinstance(node.value, ast.Constant)
            and isinstance(node.value.value, str))


def float_literal_bits(text):
    sign, digits, exponent = decimal.Decimal(text).as_tuple()
    return (math.ceil(len(digits) * math.log2(10))
            + (2 * abs(exponent).bit_length() + 2) + 1)


def constant_bits(node, source):
    v = node.value
    if v is None or v is True or v is False or v is Ellipsis:
        return 1
    if isinstance(v, int):
        return 2 * abs(v).bit_length() + 2
    if isinstance(v, float):
        return float_literal_bits(ast.get_source_segment(source, node))
    if isinstance(v, str):
        # READING: "bytes" of a string = length of its UTF-8 encoding.
        return 8 * len(v.encode("utf-8")) + 8
    if isinstance(v, bytes):
        # READING: a bytes literal is charged like a string.
        return 8 * len(v) + 8
    if isinstance(v, complex):
        # READING: an imaginary literal is charged like the float written before the j.
        return float_literal_bits(ast.get_source_segment(source, node).rstrip("jJ"))
    raise Rejected("constant of unsupported type %s" % type(v).__name__)


def identifier_uses(node):
    """The identifier uses that RULES.md lists, for one node."""
    if isinstance(node, ast.Name):
        return [node.id]
    if isinstance(node, ast.Attribute):
        return [node.attr]
    if isinstance(node, (ast.FunctionDef, ast.AsyncFunctionDef, ast.ClassDef)):
        return [node.name]
    if isinstance(node, ast.arg):
        return [node.arg]
    if isinstance(node, ast.keyword):
        return [node.arg] if node.arg is not None else []
    if isinstance(node, ast.alias):
        return [node.name] + ([node.asname] if node.asname is not None else [])
    if isinstance(node, (ast.Global, ast.Nonlocal)):
        return list(node.names)
    if isinstance(node, ast.ExceptHandler):
        return [node.name] if node.name is not None else []
    return []


def walk_charged(tree):
    """Every node that is charged: all but Load/Store/Del and string-only statements."""
    stack = [tree]
    while stack:
        node = stack.pop()
        if isinstance(node, (ast.Load, ast.Store, ast.Del)):
            continue
        if is_free_statement(node):
            continue
        yield node
        stack.extend(ast.iter_child_nodes(node))


def program_cost(source):
    """Return (program_bits, breakdown dict)."""
    tree = ast.parse(source)
    n_nodes = 0
    uses = []
    const = 0
    for node in walk_charged(tree):
        n_nodes += 1
        uses.extend(identifier_uses(node))
        if isinstance(node, ast.Constant):
            const += constant_bits(node, source)
    distinct = len(set(uses))
    per_use = (distinct - 1).bit_length() if distinct else 0   # ceil(log2 V), exactly
    bits = NODE_BITS * n_nodes + per_use * len(uses) + const
    return bits, {"nodes": n_nodes, "identifier_uses": len(uses),
                  "distinct_identifiers": distinct, "bits_per_use": per_use,
                  "constant_bits": const}


# ----------------------------------------------------------------------------------
# what is not allowed (static part)
# ----------------------------------------------------------------------------------

def check_allowed(source):
    tree = ast.parse(source)
    for node in ast.walk(tree):
        if isinstance(node, ast.Import):
            for a in node.names:
                # READING: only the two modules themselves, not dotted submodules.
                if a.name not in ALLOWED_MODULES:
                    raise Rejected("import of %r is not allowed" % a.name)
        elif isinstance(node, ast.ImportFrom):
            if node.level or node.module not in ALLOWED_MODULES:
                raise Rejected("import from %r is not allowed" % node.module)
        # READING: "names or attributes that start with _" covers every identifier
        # use, not only Name and Attribute nodes.
        for ident in identifier_uses(node):
            for part in ident.split("."):
                if part.startswith("_"):
                    raise Rejected("identifier %r starts with an underscore" % ident)
                if part in BANNED_IDENTIFIERS:
                    raise Rejected("use of %r is not allowed" % ident)
        if isinstance(node, ast.Attribute) and node.attr in BANNED_ATTRIBUTES:
            raise Rejected("attribute %r is not allowed" % node.attr)
        if isinstance(node, ast.alias):
            if node.name in BANNED_ATTRIBUTES:
                raise Rejected("import of %r is not allowed" % node.name)


# ----------------------------------------------------------------------------------
# running the submission
# ----------------------------------------------------------------------------------

def restricted_import(name, globals=None, locals=None, fromlist=(), level=0):
    if level != 0 or name not in ALLOWED_MODULES:
        raise ImportError("import of %r is not allowed" % name)
    return __import__(name, globals, locals, fromlist, level)


def make_builtins():
    import builtins
    table = {name: getattr(builtins, name) for name in BUILTIN_NAMES}
    for cls in EXCEPTION_CLASSES:
        table[cls.__name__] = cls
    table["print"] = lambda *args, **kwargs: None
    table["__import__"] = restricted_import
    table["__build_class__"] = builtins.__build_class__
    return table


def load_model(source, path):
    namespace = {"__builtins__": make_builtins(), "__name__": "model"}
    exec(compile(source, path, "exec"), namespace)
    if not callable(namespace.get("predict")):
        raise Rejected("the file does not define predict(Z, N, sigma, known)")
    return namespace


def as_real(value, what):
    if isinstance(value, bool) or isinstance(value, (str, bytes, complex)):
        raise Rejected("%s must be a real number, got %r" % (what, value))
    try:
        number = float(value)
    except (TypeError, ValueError):
        raise Rejected("%s must be a real number, got %r" % (what, value))
    if not math.isfinite(number):
        raise Rejected("%s must be finite, got %r" % (what, value))
    return number


def is_scalar(value):
    if isinstance(value, (list, tuple, str, bytes, dict, set, frozenset)):
        return False
    try:
        float(value)
    except (TypeError, ValueError):
        return False
    return True


def parse_prediction(result):
    """Return (mu, [(w, s), ...]) with weights that sum to one."""
    if not isinstance(result, (tuple, list)) or len(result) != 2:
        raise Rejected("predict must return (mu, s) or (mu, [(w, s), ...])")
    mu = as_real(result[0], "mu")
    spread = result[1]
    if is_scalar(spread):
        pairs = [(1.0, spread)]
    else:
        try:
            pairs = [tuple(p) for p in spread]
        except TypeError:
            raise Rejected("the second item must be a number or a list of (w, s)")
    if not 1 <= len(pairs) <= MAX_COMPONENTS:
        raise Rejected("a mixture needs 1 to %d components" % MAX_COMPONENTS)
    comps = []
    for pair in pairs:
        if len(pair) != 2:
            raise Rejected("each mixture component must be a pair (w, s)")
        w = as_real(pair[0], "weight")
        s = as_real(pair[1], "s")
        # READING: weights are non-negative; widths are non-negative.
        if w < 0:
            raise Rejected("negative weight %r" % w)
        if s < 0:
            raise Rejected("negative width %r" % s)
        comps.append((w, s))
    total = math.fsum(w for w, _ in comps)
    if not total > 0:
        raise Rejected("weights sum to zero")
    # READING: weights are normalised so that q is a probability density.
    return mu, [(w / total, s) for w, s in comps]


LOG_2PI = math.log(2.0 * math.pi)
LN2 = math.log(2.0)


def nuclide_bits(x, sigma, mu, comps):
    """-log2(q(x) * sigma), q = sum_k w_k Normal(mu, s_k^2 + sigma^2), in log space."""
    terms = []
    for w, s in comps:
        if w == 0.0:
            continue
        var = s * s + sigma * sigma
        terms.append(math.log(w) - 0.5 * (LOG_2PI + math.log(var))
                     - (x - mu) ** 2 / (2.0 * var))
    top = max(terms)
    log_q = top + math.log(math.fsum(math.exp(t - top) for t in terms))
    return -(log_q + math.log(sigma)) / LN2


def read_table(path=DATA):
    rows = []
    with open(path, encoding="ascii") as handle:
        header = handle.readline().strip().split(",")
        if header != ["Z", "N", "A", "mass_excess_keV", "sigma_keV"]:
            raise SystemExit("unexpected header in %s: %r" % (path, header))
        for line in handle:
            line = line.strip()
            if not line:
                continue
            z, n, a, mass, sig = line.split(",")
            rows.append((int(z), int(n), float(mass), float(sig), mass, sig))
    return rows


def decode_order(namespace, nuclides):
    n = len(nuclides)
    order = namespace.get("order")
    if order is None:
        return list(range(n))
    if not callable(order):
        raise Rejected("order is defined but is not a function")
    returned = order([tuple(t) for t in nuclides])
    try:
        raw = list(returned)
    except TypeError:
        raise Rejected("order must return a sequence of indices")
    perm = []
    for item in raw:
        if isinstance(item, (bool, float, str, bytes)):
            raise Rejected("order returned a non-integer index %r" % (item,))
        try:
            perm.append(item.__index__())
        except (AttributeError, TypeError):
            raise Rejected("order returned a non-integer index %r" % (item,))
    if sorted(perm) != list(range(n)):
        raise Rejected("order did not return a permutation of range(%d)" % n)
    return perm


def score(path, detail=None):
    with open(path, encoding="utf-8") as handle:
        source = handle.read()
    program_bits, breakdown = program_cost(source)
    check_allowed(source)

    table = read_table()
    nuclides = [(z, n, sig) for z, n, _, sig, _, _ in table]

    def out_of_time(signum, frame):
        raise Rejected("the run did not finish within %d seconds" % TIME_LIMIT_S)

    signal.signal(signal.SIGALRM, out_of_time)
    signal.alarm(TIME_LIMIT_S)
    started = time.time()
    try:
        namespace = load_model(source, path)
        perm = decode_order(namespace, nuclides)
        predict = namespace["predict"]
        known = {}
        view = types.MappingProxyType(known)      # READING: "read-only dict"
        bits = [None] * len(table)
        mus = [None] * len(table)
        for i in perm:
            z, n, x, sigma, _, _ = table[i]
            mu, comps = parse_prediction(predict(z, n, sigma, view))
            bits[i] = nuclide_bits(x, sigma, mu, comps)
            mus[i] = mu
            known[(z, n)] = x
    finally:
        signal.alarm(0)
    seconds = time.time() - started

    data_bits = math.fsum(bits)
    errors = sorted(abs(row[2] - mu) for row, mu in zip(table, mus))
    count = len(errors)
    median = (errors[count // 2] if count % 2
              else 0.5 * (errors[count // 2 - 1] + errors[count // 2]))
    rms = math.sqrt(math.fsum(e * e for e in errors) / count)

    if detail:
        with open(detail, "w", encoding="ascii") as handle:
            handle.write("Z,N,mass_excess_keV,sigma_keV,mu_keV,bits\n")
            for row, mu, b in zip(table, mus, bits):
                handle.write("%d,%d,%r,%r,%r,%r\n" % (row[0], row[1], row[2], row[3], mu, b))

    return {
        "rules": "1",
        "model": path,
        "n": count,
        "program_bits": program_bits,
        "data_bits": round(data_bits, 1),
        "total_bits": round(program_bits + data_bits, 1),
        "data_bits_per_nuclide": round(data_bits / count, 3),
        "rms_keV": round(rms, 1),
        "median_abs_keV": round(median, 1),
        "seconds": round(seconds, 1),
        "data_bits_unrounded": data_bits,
        "program_breakdown": breakdown,
    }


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    parser.add_argument("model")
    parser.add_argument("--detail", metavar="OUT.csv", default=None)
    args = parser.parse_args(argv)
    try:
        result = score(args.model, args.detail)
    except Rejected as problem:
        print(json.dumps({"rules": "1", "model": args.model, "error": str(problem)}))
        return 1
    print(json.dumps(result))
    return 0


if __name__ == "__main__":
    sys.exit(main())
