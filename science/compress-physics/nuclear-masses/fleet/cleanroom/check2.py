#!/usr/bin/env python3
"""check2.py: a second, independent scorer for the nuclear-mass compression task (rules v2.1).

Written from RULES.md alone.  The first scorer (checker/check.py) was never opened;
it was only run as a program on small test models, and its answers were compared
with this program's.  Every place where RULES.md leaves a choice open is marked
"READING" below; REPORT.md lists them, with the reading first chosen here, what the
first scorer does, and a proposed rewording of the rule.

    python3 fleet/cleanroom/check2.py path/to/model.py [--detail out.csv] [--twice]

Prints one JSON object.  Keys shared with the first scorer: rules, model, n,
program_bits, data_bits, total_bits, data_bits_per_nuclide, rms_keV,
median_abs_keV, worst, seconds (or model, error).  Extra keys of this scorer:
data_bits_unrounded, program_breakdown, audit_flags.

--twice scores the file two more times in fresh processes with different string-hash
seeds and refuses it if the totals differ (RULES.md gives that job to the leaderboard).
"""
import argparse
import ast
import decimal
import faulthandler
import json
import math
import os
import signal
import subprocess
import sys
import time
import types

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(HERE, os.pardir, os.pardir))
DATA = os.path.join(ROOT, "data", "ame2020_gs.csv")

RULES_VERSION = "2.1"
NODE_BITS = 5
MAX_COMPONENTS = 8
TIME_LIMIT_S = 600

ALLOWED_MODULES = ("math", "numpy", "numpy.linalg")

BUILTIN_NAMES = """
abs all any bool dict divmod enumerate filter float frozenset int isinstance len list
map max min pow range reversed round set slice sorted str sum tuple zip
""".split()

EXCEPTION_CLASSES = (
    ArithmeticError, Exception, FloatingPointError, IndexError, KeyError, OverflowError,
    ValueError, ZeroDivisionError, TypeError, StopIteration,
)

BANNED_NAMES = frozenset("""
__import__ breakpoint bytearray bytes callable classmethod compile delattr dir eval exec
exit getattr globals hasattr help id input iter locals memoryview next object open
property quit setattr staticmethod super type vars
""".split())

BANNED_ATTRIBUTE_PREFIXES = ("_", "gi_", "cr_", "ag_", "co_", "f_", "tb_", "func_")

BANNED_ATTRIBUTES = frozenset("""
DataSource as_strided builtins byte_bounds char core cr_frame ctypes ctypeslib data
distutils dtypes dump dumps emath errstate exceptions f2py f_back f_globals f_locals fft
format format_map frombuffer fromfile fromiter fromregex fromstring genfromtxt getbuffer
getfield gi_frame info inspect lib load loads loadtxt lookfor ma matrixlib memmap mro
open os overrides polynomial random rec save savetxt savez savez_compressed seterr
seterrcall setfield setflags show_config source stride_tricks strides strings sys
tb_frame testing tobytes tofile tostring typing version with_traceback
""".split())

BANNED_CONSTRUCTS = tuple(
    getattr(ast, name) for name in (
        "AsyncFunctionDef", "AsyncFor", "AsyncWith", "Await", "With", "Match",
        "TypeAlias", "TryStar", "TypeVar", "ParamSpec", "TypeVarTuple")
    if hasattr(ast, name))

NUMPY_TOP = """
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
""".split()

NUMPY_LINALG = """
lstsq solve inv pinv norm det slogdet svd eigh eigvalsh eig qr cholesky matrix_rank cond
multi_dot LinAlgError
""".split()


class Rejected(Exception):
    """The submission breaks a rule."""


# Under v2 a submission was handed the real math module and could assign to its
# attributes.  Under v2.1 it gets a private copy (make_math below).  As a second line
# of defence, everything this scorer needs from math after the submission has started
# is still bound here, once, beforehand, and a change to the real module is reported.
_log, _exp, _isfinite, _sqrt, _fsum = math.log, math.exp, math.isfinite, math.sqrt, math.fsum
_MATH_BEFORE = dict(vars(math))


# ----------------------------------------------------------------------------------
# program_bits
# ----------------------------------------------------------------------------------

def is_free_statement(node):
    """A statement that is a single plain string literal, wherever it stands."""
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
        return 8 * len(v.encode("utf-8")) + 8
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
    """Every node that is charged: all but Load/Store/Del and free string statements."""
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
    distinct = set(uses)
    per_use = max(1, (len(distinct) - 1).bit_length()) if distinct else 0
    # READING: "its spelling" is the identifier as the syntax tree holds it, that is
    # after Python's NFKC normalisation, not the characters typed in the file.
    spelling = sum(8 * len(name.encode("utf-8")) for name in distinct)
    bits = NODE_BITS * n_nodes + per_use * len(uses) + spelling + const
    return bits, {"nodes": n_nodes, "identifier_uses": len(uses),
                  "distinct_identifiers": len(distinct), "bits_per_use": per_use,
                  "spelling_bits": spelling, "constant_bits": const}


# ----------------------------------------------------------------------------------
# what is not allowed (static part)
# ----------------------------------------------------------------------------------

def attribute_banned(name):
    return name.startswith(BANNED_ATTRIBUTE_PREFIXES) or name in BANNED_ATTRIBUTES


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
                # READING: RULES.md does not say that the names in "from M import x"
                # are held to the attribute rule.  They are here, because the
                # statement is the attribute M.x by another road.
                if a.name == "*" or attribute_banned(a.name):
                    raise Rejected("import not allowed: %s" % a.name)
        elif isinstance(node, ast.Name):
            # READING: "variable names" are Name nodes.  Arguments, definitions,
            # keywords and aliases are not checked.
            if node.id.startswith("__") or node.id in BANNED_NAMES:
                raise Rejected("name not allowed: %s" % node.id)
        elif isinstance(node, ast.Attribute):
            if attribute_banned(node.attr):
                raise Rejected("attribute not allowed: %s" % node.attr)


# ----------------------------------------------------------------------------------
# running the submission
# ----------------------------------------------------------------------------------

def make_math():
    """math as a submission sees it: a private copy of the module's public names.
    READING: "public" means not starting with an underscore.  The rules do not give
    the order of the names, which shows in str(math).  First reading: the order of the
    module's own dictionary.  The first scorer stores them sorted; followed here."""
    return types.SimpleNamespace(
        **{name: getattr(math, name) for name in sorted(vars(math))
           if not name.startswith("_")})


def make_numpy():
    """numpy as a submission sees it: the printed lists and nothing else."""
    import numpy
    import numpy.linalg
    # "plus empty and empty_like, which return zeros, and linalg"
    # READING: the order of the names shows in str(numpy) and is not given.  First
    # reading: the printed list, then empty, empty_like, linalg.  The first scorer
    # puts linalg first; followed here.
    top = {"linalg": types.SimpleNamespace(
        **{name: getattr(numpy.linalg, name) for name in NUMPY_LINALG})}
    top.update((name, getattr(numpy, name)) for name in NUMPY_TOP)
    top["empty"] = numpy.zeros
    top["empty_like"] = numpy.zeros_like
    return types.SimpleNamespace(**top)


def make_import(fake_numpy, fake_math):
    def restricted_import(name, globals=None, locals=None, fromlist=(), level=0):
        if level == 0:
            if name == "math":
                return fake_math
            if name == "numpy":
                return fake_numpy
            if name == "numpy.linalg":
                return fake_numpy.linalg if fromlist else fake_numpy
            if name.startswith("numpy."):
                # numpy loading one of its own helper modules on first use.  The call
                # comes from C code, which ignores what is returned here.
                return __import__(name, globals, locals, fromlist, level)
        raise ImportError("import not allowed: %s" % name)
    return restricted_import


def make_builtins(fake_numpy, fake_math):
    import builtins
    table = {name: getattr(builtins, name) for name in BUILTIN_NAMES}
    for cls in EXCEPTION_CLASSES:
        table[cls.__name__] = cls
    table["print"] = lambda *args, **kwargs: None
    table["__import__"] = make_import(fake_numpy, fake_math)
    table["__build_class__"] = builtins.__build_class__
    return table


def strip_free_statements(tree):
    """Delete free string statements before the program runs.
    READING: where that would leave a block empty, a `pass` takes its place."""
    for node in ast.walk(tree):
        for field, value in ast.iter_fields(node):
            if isinstance(value, list) and value and isinstance(value[0], ast.stmt):
                kept = [s for s in value if not is_free_statement(s)]
                if len(kept) != len(value):
                    if not kept:
                        kept = [ast.copy_location(ast.Pass(), value[0])]
                    setattr(node, field, kept)
    return tree


# A tripwire that goes beyond the first scorer: note file, process and network events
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
    """Return [(w, mu, s), ...] with weights that sum to one."""
    if not isinstance(result, (tuple, list)):
        raise Rejected("predict must return a tuple or list")
    if len(result) > 0 and isinstance(result[0], (tuple, list)):
        comps = []                                   # third form
        for item in result:
            if not isinstance(item, (tuple, list)) or len(item) != 3:
                raise Rejected("every component must be a tuple or list (w, mu, s)")
            comps.append((float(item[0]), float(item[1]), float(item[2])))
    else:
        if len(result) != 2:
            raise Rejected("predict must return (mu, s), (mu, [(w, s), ...]) "
                           "or [(w, mu, s), ...]")
        mu = float(result[0])
        spread = result[1]
        if isinstance(spread, (tuple, list)):
            comps = []
            for pair in spread:
                # "each pair must itself be a tuple or list of two"
                if not isinstance(pair, (tuple, list)) or len(pair) != 2:
                    raise Rejected("every pair must be a tuple or list (w, s)")
                comps.append((float(pair[0]), mu, float(pair[1])))
        else:
            comps = [(1.0, mu, float(spread))]
    if not 1 <= len(comps) <= MAX_COMPONENTS:
        raise Rejected("1 to %d mixture components" % MAX_COMPONENTS)
    for w, mu, s in comps:
        if not (_isfinite(w) and _isfinite(mu) and _isfinite(s)):
            raise Rejected("every number must be finite")
        if not (w > 0.0 and s >= 0.0):
            raise Rejected("weights must be > 0 and scales >= 0")
    total = sum(w for w, _, _ in comps)
    return [(w / total, mu, s) for w, mu, s in comps]


LOG_2PI = math.log(2.0 * math.pi)
LN2 = math.log(2.0)


def nuclide_bits(x, sigma, comps):
    """-log2(q(x) * sigma), q = sum_k w_k Normal(mu_k, s_k^2 + sigma^2), in log space."""
    terms = []
    for w, mu, s in comps:
        var = s * s + sigma * sigma
        terms.append(_log(w) - 0.5 * (LOG_2PI + _log(var))
                     - (x - mu) ** 2 / (2.0 * var))
    top = max(terms)
    log_q = top + _log(sum(_exp(t - top) for t in terms))
    return -(log_q + _log(sigma)) / LN2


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
    perm = [int(i) for i in namespace["order"]([tuple(t) for t in nuclides])]
    if sorted(perm) != list(range(n)):
        raise Rejected("order() must return a permutation of range(n)")
    return perm


def run_model(source, path, table):
    """Load the submission and decode the table.  Returns (perm, mus, bits)."""
    nuclides = [(z, n, sig) for z, n, _, sig in table]
    namespace = {"__builtins__": make_builtins(make_numpy(), make_math()),
                 "__name__": "model"}
    program = strip_free_statements(ast.parse(source))
    exec(compile(program, path, "exec"), namespace)
    if "predict" not in namespace:
        raise Rejected("model must define predict(Z, N, sigma, known)")
    perm = decode_order(namespace, nuclides)
    known = {}
    mus, bits = {}, {}
    for i in perm:
        z, n, x, sigma = table[i]
        # "a fresh view of a copy at every call": nothing a submission does to what it
        # is handed can reach the dictionary kept here.
        view = types.MappingProxyType(dict(known))
        comps = parse_prediction(namespace["predict"](z, n, sigma, view))
        b = nuclide_bits(x, sigma, comps)
        if not _isfinite(b):
            raise Rejected("non-finite code length at Z=%d N=%d" % (z, n))
        # READING: RULES.md does not say what the "mu" of a mixture with several means
        # is in the detail file and in rms_keV.  First reading: the mixture mean.
        mus[i] = sum(w * mu for w, mu, _ in comps)
        bits[i] = b
        known[(z, n)] = x
    return perm, mus, bits


def refuse_and_stop(path, message):
    """Print a refusal and end the process at once, without unwinding the submission."""
    result = {"model": path, "error": "rule: %s" % message}
    if AUDIT["flags"]:
        result["audit_flags"] = list(AUDIT["flags"])
    try:
        sys.stdout.write(json.dumps(result) + "\n")
        sys.stdout.flush()
    finally:
        os._exit(1)


def score(path, detail=None):
    with open(path, encoding="utf-8") as handle:
        source = handle.read()
    tree = ast.parse(source)
    check_allowed(tree)
    program_bits, breakdown = program_cost(source, tree)
    table = read_table()

    import numpy
    import numpy.linalg        # loaded now, so that the submission's import opens no file

    late = []
    too_long = "the run did not finish within %d seconds" % TIME_LIMIT_S

    def out_of_time(signum, frame):
        late.append(1)
        if len(late) >= 3:
            # The time-out was raised twice and the run is still going: the submission
            # caught it.  "A file still running then is refused": stop here.
            refuse_and_stop(path, too_long)
        raise Rejected(too_long)

    # "A run must ... finish within 600 seconds; a file still running then is refused."
    # Three lines of defence.  At the limit an exception is raised inside the run.  The
    # alarm then repeats every second, and at the third the refusal is printed and the
    # process ends, whatever the submission catches.  A submission stuck inside one long
    # C call never reaches either, so a watchdog that needs no interpreter ends the
    # process ten seconds after the limit (message on stderr, exit status 1, no score).
    # The elapsed time is checked once more after the run.
    signal.signal(signal.SIGALRM, out_of_time)
    signal.setitimer(signal.ITIMER_REAL, TIME_LIMIT_S, 1.0)
    faulthandler.dump_traceback_later(TIME_LIMIT_S + 10, exit=True)
    started = time.time()
    AUDIT["on"] = True
    try:
        perm, mus, bits = run_model(source, path, table)
    finally:
        AUDIT["on"] = False
        signal.setitimer(signal.ITIMER_REAL, 0)
        faulthandler.cancel_dump_traceback_later()
        changed = sorted(k for k in set(_MATH_BEFORE) | set(vars(math))
                         if _MATH_BEFORE.get(k, AUDIT) is not vars(math).get(k, AUDIT))
        if changed:
            AUDIT["flags"].append("math module modified: " + " ".join(changed))
    seconds = time.time() - started
    if late or seconds > TIME_LIMIT_S:
        raise Rejected("the run did not finish within %d seconds" % TIME_LIMIT_S)

    data_bits = 0.0
    for i in perm:                       # running sum in decode order
        data_bits += bits[i]
    errors = sorted(abs(table[i][2] - mus[i]) for i in perm)
    count = len(errors)
    median = (errors[count // 2] if count % 2
              else 0.5 * (errors[count // 2 - 1] + errors[count // 2]))
    rms = _sqrt(_fsum(e * e for e in errors) / count)
    worst = max(perm, key=lambda i: bits[i])

    if detail:
        with open(detail, "w", encoding="ascii") as handle:
            handle.write("Z,N,mass_excess_keV,sigma_keV,mu_keV,bits\n")
            for i in perm:               # decode order
                z, n, x, sigma = table[i]
                handle.write("%d,%d,%r,%r,%r,%r\n" % (z, n, x, sigma, mus[i], bits[i]))

    try:
        shown = os.path.relpath(os.path.abspath(path), ROOT)
    except ValueError:
        shown = path
    return {
        "rules": RULES_VERSION,
        "model": shown,
        "n": count,
        "program_bits": program_bits,
        "data_bits": round(data_bits, 1),
        "total_bits": round(program_bits + data_bits, 1),
        "data_bits_per_nuclide": round(data_bits / count, 3),
        "rms_keV": round(rms, 1),
        "median_abs_keV": round(median, 1),
        "worst": {"Z": table[worst][0], "N": table[worst][1],
                  "bits": round(bits[worst], 1)},
        "seconds": round(seconds, 1),
        "data_bits_unrounded": data_bits,
        "program_breakdown": breakdown,
        "audit_flags": list(AUDIT["flags"]),
    }


def score_twice(path):
    """Score the file in two fresh processes with different string-hash seeds."""
    totals = []
    for seed in ("1", "2"):
        env = dict(os.environ, PYTHONHASHSEED=seed)
        done = subprocess.run([sys.executable, os.path.abspath(__file__), path],
                              capture_output=True, text=True, env=env)
        lines = done.stdout.strip().splitlines()
        result = json.loads(lines[-1]) if lines else {"error": "no output"}
        if "error" in result:
            return result
        totals.append(result["data_bits_unrounded"])
    if totals[0] != totals[1]:
        raise Rejected("not deterministic: data_bits %r and %r in two runs"
                       % (totals[0], totals[1]))
    return None


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    parser.add_argument("model")
    parser.add_argument("--detail", metavar="OUT.csv", default=None)
    parser.add_argument("--twice", action="store_true")
    args = parser.parse_args(argv)
    sys.addaudithook(_audit)
    try:
        result = score(args.model, args.detail)
        if args.twice:
            result = score_twice(args.model) or dict(result, deterministic=True)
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
