#!/usr/bin/env python3
"""check2.py: a second, independent scorer for the nuclear-mass compression task.

Written from RULES.md alone.  The first scorer (checker/check.py) was never opened;
it was only run as a black box on small test models, and its answers were compared
with this program's.  Every place where RULES.md leaves a choice open is marked
"READING" below; REPORT.md lists them, with the reading first chosen here, what the
black box does, and a proposed rewording of the rule.

    python3 fleet/cleanroom/check2.py path/to/model.py [--detail out.csv]

Prints one JSON object.  Keys shared with the first scorer: rules, model, n,
program_bits, data_bits, total_bits, data_bits_per_nuclide, rms_keV,
median_abs_keV, seconds (or model, error).  Extra keys of this scorer:
data_bits_unrounded, program_breakdown, audit_flags.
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

# READING: "Imports other than math and numpy".  First reading: exactly those two
# modules.  The black box also accepts the submodule numpy.linalg (and no other).
ALLOWED_MODULES = ("math", "numpy", "numpy.linalg")

BUILTIN_NAMES = (
    "abs all any bool dict divmod enumerate filter float frozenset int isinstance "
    "len list map max min pow range reversed round set slice sorted str sum tuple zip"
).split()

# READING: "the common arithmetic and lookup exception classes".  First reading:
# ArithmeticError and LookupError with their subclasses.  The black box provides
# these ten (LookupError is not among them; ValueError, TypeError, Exception and
# StopIteration are).
EXCEPTION_CLASSES = (
    ArithmeticError, ZeroDivisionError, OverflowError, FloatingPointError,
    KeyError, IndexError, ValueError, TypeError, Exception, StopIteration,
)

# READING: "getattr, eval and the rest of the list in checker/check.py".  RULES.md does
# not give the list.  These two lists were recovered from the black box by probing
# 150 builtin names and 1,077 attribute names; a name outside those candidates could
# still be on the black box's list without being here.
BANNED_NAMES = frozenset("""
breakpoint bytearray bytes callable classmethod compile delattr dir eval exec exit
getattr globals hasattr help id input iter locals memoryview next object open
property quit setattr staticmethod super type vars
""".split())

BANNED_ATTRIBUTES = frozenset("""
DataSource cr_frame ctypes ctypeslib dump dumps errstate f2py f_back f_globals
f_locals format format_map frombuffer fromfile fromiter fromregex fromstring
genfromtxt gi_frame info lib load loads loadtxt memmap random save savetxt savez
savez_compressed seterr seterrcall show_config stride_tricks tb_frame testing
tobytes tofile
""".split())

# Not in RULES.md at all: the black box refuses these statements.
BANNED_CONSTRUCTS = tuple(
    getattr(ast, name) for name in (
        "AsyncFunctionDef", "AsyncFor", "AsyncWith", "Await", "With", "Match",
        "TypeAlias", "TryStar")
    if hasattr(ast, name))


class Rejected(Exception):
    """The submission breaks a rule."""


# ----------------------------------------------------------------------------------
# program_bits
# ----------------------------------------------------------------------------------

def is_free_statement(node):
    """A statement that consists only of a string: a docstring or any bare string.
    READING: anywhere in the file, not only in docstring position."""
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
        # READING: "bytes" of a string = length of the UTF-8 encoding of its value.
        return 8 * len(v.encode("utf-8")) + 8
    # READING: RULES.md prices no other constant.  First reading: charge bytes like
    # strings and imaginary literals like floats.  The black box refuses both.
    raise Rejected("constant type not allowed: %s" % type(v).__name__)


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


def program_cost(source, tree=None):
    """Return (program_bits, breakdown dict)."""
    if tree is None:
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
    # READING: ceil(log2 V) is 0 when V = 1.  The black box charges at least 1 bit
    # per use, i.e. max(1, ceil(log2 V)); the two differ only for one-identifier files.
    per_use = max(1, (distinct - 1).bit_length()) if distinct else 0
    bits = NODE_BITS * n_nodes + per_use * len(uses) + const
    return bits, {"nodes": n_nodes, "identifier_uses": len(uses),
                  "distinct_identifiers": distinct, "bits_per_use": per_use,
                  "constant_bits": const}


# ----------------------------------------------------------------------------------
# what is not allowed (static part)
# ----------------------------------------------------------------------------------

def check_allowed(tree):
    for node in ast.walk(tree):
        if isinstance(node, BANNED_CONSTRUCTS):
            raise Rejected("construct not allowed: %s" % type(node).__name__)
        if isinstance(node, ast.Import):
            for a in node.names:
                if a.name not in ALLOWED_MODULES:
                    raise Rejected("import not allowed: %s" % a.name)
        elif isinstance(node, ast.ImportFrom):
            if node.level or node.module not in ALLOWED_MODULES:
                raise Rejected("import not allowed: %s" % node.module)
            for a in node.names:
                # "from numpy import load" is the attribute numpy.load by another road.
                if a.name == "*" or a.name.startswith("_") or a.name in BANNED_ATTRIBUTES:
                    raise Rejected("import not allowed: %s" % a.name)
        elif isinstance(node, ast.Name):
            # READING: "names ... that start with _".  First reading: every identifier
            # use (names, arguments, definitions, keywords, aliases) with one leading
            # underscore.  The black box refuses only Name nodes, and only those that
            # start with two underscores or are on its list.
            if node.id.startswith("__") or node.id in BANNED_NAMES:
                raise Rejected("name not allowed: %s" % node.id)
        elif isinstance(node, ast.Attribute):
            if node.attr.startswith("_") or node.attr in BANNED_ATTRIBUTES:
                raise Rejected("attribute not allowed: %s" % node.attr)


# ----------------------------------------------------------------------------------
# running the submission
# ----------------------------------------------------------------------------------

def restricted_import(name, globals=None, locals=None, fromlist=(), level=0):
    if level != 0 or name not in ALLOWED_MODULES:
        raise ImportError("import not allowed: %s" % name)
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


# A tripwire that goes beyond the black box: note file, process and network events
# raised while the submission runs.  They are reported in "audit_flags", not refused,
# so the two scorers cannot disagree because of it.
AUDIT = {"on": False, "flags": []}
_SAFE_PREFIXES = tuple(sorted({os.path.realpath(p) for p in
                               (sys.prefix, sys.base_prefix, sys.exec_prefix) if p}))
_WATCHED = ("os.system", "os.exec", "os.posix_spawn", "os.spawn", "os.fork",
            "subprocess.Popen", "socket.connect", "socket.bind", "socket.getaddrinfo",
            "ctypes.dlopen", "sys._getframe")


def _audit(event, args):
    if not AUDIT["on"] or len(AUDIT["flags"]) >= 20:
        return
    if event in ("open", "os.listdir", "os.scandir"):
        # Reading inside the Python installation is what a lazy import does; pass it.
        target = args[0] if args else None
        if isinstance(target, (str, bytes, os.PathLike)):
            real = os.path.realpath(os.fsdecode(target))
            if real.startswith(_SAFE_PREFIXES):
                return
        AUDIT["flags"].append("%s %r" % (event, target))
    elif event in _WATCHED:
        AUDIT["flags"].append(event)


def parse_prediction(result):
    """Return (mu, [(w, s), ...]) with weights that sum to one."""
    if not isinstance(result, (tuple, list)) or len(result) != 2:
        raise Rejected("predict must return (mu, s) or (mu, [(w, s), ...])")
    # READING: which types count as numbers.  First reading: real numbers only (no
    # bool, no str).  The black box converts with float(), so True and '2e4' pass.
    mu = float(result[0])
    if not math.isfinite(mu):
        raise Rejected("mu is not finite")
    spread = result[1]
    # READING: how a mixture is told from a single width.  First reading: anything
    # that is not a number is iterated.  The black box treats exactly list and tuple
    # as a mixture and passes everything else to float().
    if isinstance(spread, (list, tuple)):
        comps = []
        for pair in spread:
            w, s = pair
            comps.append((float(w), float(s)))
    else:
        comps = [(1.0, float(spread))]
    if not 1 <= len(comps) <= MAX_COMPONENTS:
        raise Rejected("1 to %d mixture components" % MAX_COMPONENTS)
    for w, s in comps:
        # READING: RULES.md sets no conditions.  First reading: w >= 0 and s >= 0.
        # The black box wants w > 0 (a zero weight is refused) and s >= 0, finite.
        if not (math.isfinite(w) and math.isfinite(s) and w > 0.0 and s >= 0.0):
            raise Rejected("weights must be > 0 and scales >= 0, all finite")
    # READING: RULES.md writes q = sum_k w_k Normal(...) and does not say that the
    # weights must sum to one.  Both scorers divide the weights by their sum.
    total = sum(w for w, _ in comps)
    return mu, [(w / total, s) for w, s in comps]


LOG_2PI = math.log(2.0 * math.pi)
LN2 = math.log(2.0)


def nuclide_bits(x, sigma, mu, comps):
    """-log2(q(x) * sigma), q = sum_k w_k Normal(mu, s_k^2 + sigma^2), in log space.
    READING: the formula in RULES.md underflows to q = 0 for a far-off prediction;
    both scorers work with logarithms, so such a prediction costs a finite number."""
    terms = []
    for w, s in comps:
        var = s * s + sigma * sigma
        terms.append(math.log(w) - 0.5 * (LOG_2PI + math.log(var))
                     - (x - mu) ** 2 / (2.0 * var))
    top = max(terms)
    log_q = top + math.log(sum(math.exp(t - top) for t in terms))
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
            rows.append((int(z), int(n), float(mass), float(sig)))
    return rows


def decode_order(namespace, nuclides):
    n = len(nuclides)
    if "order" not in namespace:
        return list(range(n))
    # READING: "returns a permutation of the indices".  First reading: a sequence of
    # integers.  The black box applies int() to each item, so 3.0, 3.7 and '3' all
    # mean index 3.
    perm = [int(i) for i in namespace["order"]([tuple(t) for t in nuclides])]
    if sorted(perm) != list(range(n)):
        raise Rejected("order() must return a permutation of range(n)")
    return perm


def run_model(source, path, table):
    """Load the submission and decode the table.  Returns (perm, mus, bits)."""
    nuclides = [(z, n, sig) for z, n, _, sig in table]
    namespace = {"__builtins__": make_builtins(), "__name__": "model"}
    exec(compile(source, path, "exec"), namespace)
    if "predict" not in namespace:
        raise Rejected("model must define predict(Z, N, sigma, known)")
    perm = decode_order(namespace, nuclides)
    known = {}
    view = types.MappingProxyType(known)      # READING: "read-only dict"
    mus, bits = {}, {}
    for i in perm:
        z, n, x, sigma = table[i]
        # READING: "predict is called once per nuclide".  First reading: the function
        # found after loading is the one called throughout.  The black box looks the
        # name up again for every call, so a file that rebinds predict changes model.
        mu, comps = parse_prediction(namespace["predict"](z, n, sigma, view))
        b = nuclide_bits(x, sigma, mu, comps)
        if not math.isfinite(b):
            raise Rejected("non-finite code length at Z=%d N=%d" % (z, n))
        mus[i], bits[i] = mu, b
        known[(z, n)] = x
    return perm, mus, bits


def score(path, detail=None):
    with open(path, encoding="utf-8") as handle:
        source = handle.read()
    tree = ast.parse(source)
    check_allowed(tree)
    program_bits, breakdown = program_cost(source, tree)
    table = read_table()

    import numpy
    import numpy.linalg        # loaded now, so that the submission's import opens no file

    def out_of_time(signum, frame):
        raise Rejected("the run did not finish within %d seconds" % TIME_LIMIT_S)

    signal.signal(signal.SIGALRM, out_of_time)
    signal.alarm(TIME_LIMIT_S)
    started = time.time()
    AUDIT["on"] = True
    try:
        perm, mus, bits = run_model(source, path, table)
    finally:
        AUDIT["on"] = False
        signal.alarm(0)
    seconds = time.time() - started

    data_bits = 0.0
    for i in perm:                       # same running sum as the black box
        data_bits += bits[i]
    errors = sorted(abs(table[i][2] - mus[i]) for i in perm)
    count = len(errors)
    median = (errors[count // 2] if count % 2
              else 0.5 * (errors[count // 2 - 1] + errors[count // 2]))
    rms = math.sqrt(math.fsum(e * e for e in errors) / count)

    if detail:
        with open(detail, "w", encoding="ascii") as handle:
            handle.write("Z,N,mass_excess_keV,sigma_keV,mu_keV,bits\n")
            for i in perm:               # decode order, as the black box writes it
                z, n, x, sigma = table[i]
                handle.write("%d,%d,%r,%r,%r,%r\n" % (z, n, x, sigma, mus[i], bits[i]))

    try:
        shown = os.path.relpath(os.path.abspath(path), ROOT)
    except ValueError:
        shown = path
    return {
        "rules": "1",
        "model": shown,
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
        "audit_flags": list(AUDIT["flags"]),
    }


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    parser.add_argument("model")
    parser.add_argument("--detail", metavar="OUT.csv", default=None)
    args = parser.parse_args(argv)
    sys.addaudithook(_audit)
    try:
        result = score(args.model, args.detail)
    except Rejected as problem:
        result = {"model": args.model, "error": "rule: %s" % problem}
    except Exception as problem:         # an error raised by the submission itself
        result = {"model": args.model,
                  "error": "%s: %s" % (type(problem).__name__, problem)}
    if "error" in result and AUDIT["flags"]:
        result["audit_flags"] = list(AUDIT["flags"])
    print(json.dumps(result))
    return 1 if "error" in result else 0


if __name__ == "__main__":
    sys.exit(main())
