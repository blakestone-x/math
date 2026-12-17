#!/usr/bin/env python3
"""Predictions for nuclides outside the table, and a calibration check of a model's
error bars.  Runs unchanged on any model the checker accepts.

    python3 predict_unmeasured.py MODEL.py [--estimated estimated.csv] [--out pred.csv]
                                  [--detail detail.csv] [--json summary.json]
                                  [--data table.csv]

--data replays another table instead of the contest table.  With a reduced table and the
removed nuclides as --estimated (see make_holdout.py) the "estimates" are measurements,
and the z statistics test the error bars k steps out against real masses.

1. The model is loaded with the checker's own functions (imported, not copied) and the
   2,549 measured masses are replayed in the model's decode order.  For every measured
   nuclide the probability integral transform (PIT) of the measured value is taken under
   the model's mixture blurred by the measurement sigma, exactly the density the score
   uses.
2. With the whole table known, predict() is asked for every nuclide of estimated.csv.
   Each query runs in a forked child that answers through a pipe, so the module-level
   state of the model is the same for every query.  The sigma passed to predict() is the
   median measurement sigma of the nearest measured nuclides (never the evaluators').
3. Definitions used in the output:
   prediction  mean of the mixture (the checker's point()).
   spread      half the width of the central 68.27% interval of the mixture.  (The
               standard deviation is also recorded; a low-weight wide component can
               make it many times larger than the interval that holds 68%.)
   steps       min |dZ| + |dN| to a measured nuclide.
   z           (prediction - estimate) / sqrt(spread^2 + estimate_sigma^2).
   window      the 24 neighbours with |dZ| <= 2 and |dN| <= 2.
   usual cells the window cells that were already decoded in at least half of the
               model's own replay predictions (for table order: the 12 backward ones).
   normal context   the number of measured nuclides on the usual cells is at least the
               10th percentile of what the model had on them during the replay.
   populated   the same test on all 24 cells, whatever their direction.
4. A second answer per nuclide, the fresh-state query: predict() is asked during the
   replay, right after the last measured nuclide of the window was decoded (if the
   window is empty: after the nearest measured nuclide).  The model then knows the
   same window, and its running state is the one it had in that region of the chart
   rather than the one left by the end of the table.
"""
import csv
import json
import math
import os
import signal
import statistics
import sys
import time
import types

for _v in ("OMP_NUM_THREADS", "OPENBLAS_NUM_THREADS", "MKL_NUM_THREADS"):
    os.environ.setdefault(_v, "1")
sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "..", "checker"))
from check import load_model, load_data, _components, point, static_check, bits_for  # noqa: E402

ND = statistics.NormalDist()
P1 = ND.cdf(1.0)
WINDOW = [(dz, dn) for dz in range(-2, 3) for dn in range(-2, 3) if dz or dn]
SYM = ("n H He Li Be B C N O F Ne Na Mg Al Si P S Cl Ar K Ca Sc Ti V Cr Mn Fe Co Ni Cu Zn "
       "Ga Ge As Se Br Kr Rb Sr Y Zr Nb Mo Tc Ru Rh Pd Ag Cd In Sn Sb Te I Xe Cs Ba La Ce "
       "Pr Nd Pm Sm Eu Gd Tb Dy Ho Er Tm Yb Lu Hf Ta W Re Os Ir Pt Au Hg Tl Pb Bi Po At Rn "
       "Fr Ra Ac Th Pa U Np Pu Am Cm Bk Cf Es Fm Md No Lr Rf Db Sg Bh Hs Mt Ds Rg Cn Nh Fl "
       "Mc Lv Ts Og").split()


def name(z, n):
    return "%d%s" % (z + n, SYM[z] if z < len(SYM) else "Z%d" % z)


def phi(z):
    return 0.5 * math.erfc(-z / math.sqrt(2.0))


def tails(x, comps, blur):
    """Lower and upper tail probabilities of x under the mixture blurred by `blur`."""
    lo = hi = 0.0
    for w, mu, s in comps:
        t = math.sqrt(s * s + blur * blur) or 1e-300
        lo += w * phi((x - mu) / t)
        hi += w * phi((mu - x) / t)
    return lo, hi


def normal_score(lo, hi):
    """Phi^-1 of a PIT value, taken from the smaller tail to keep precision."""
    if lo <= hi:
        return ND.inv_cdf(min(max(lo, 1e-300), 0.5))
    return -ND.inv_cdf(min(max(hi, 1e-300), 0.5))


def moments(comps, blur=0.0):
    m = point(comps)
    return m, math.sqrt(sum(w * (s * s + blur * blur + (mu - m) ** 2) for w, mu, s in comps))


def quantile(p, comps, blur=0.0):
    ts = [math.sqrt(s * s + blur * blur) for _, _, s in comps]
    lo = min(c[1] - 40 * t for c, t in zip(comps, ts)) - 1e-9
    hi = max(c[1] + 40 * t for c, t in zip(comps, ts)) + 1e-9
    for _ in range(64):
        mid = 0.5 * (lo + hi)
        if tails(mid, comps, blur)[0] < p:
            lo = mid
        else:
            hi = mid
    return 0.5 * (lo + hi)


def half68(comps, blur=0.0):
    return 0.5 * (quantile(P1, comps, blur) - quantile(1.0 - P1, comps, blur))


def pct(xs, q):
    xs = sorted(xs)
    return xs[min(len(xs) - 1, int(q * len(xs)))] if xs else float("nan")


def ask(mod, z, n, sg, view):
    """One predict() call in a forked child; the parent's model state is untouched."""
    r, w = os.pipe()
    pid = os.fork()
    if pid == 0:
        try:
            os.close(r)
            signal.alarm(300)
            out = json.dumps(_components(mod.predict(z, n, sg, view)))
        except BaseException as e:  # reported to the parent, never raised in the child
            out = json.dumps({"error": "%s: %s" % (type(e).__name__, e)})
        try:
            buf = out.encode()
            while buf:
                buf = buf[os.write(w, buf):]
        finally:
            os._exit(0)
    os.close(w)
    buf = b""
    while True:
        chunk = os.read(r, 65536)
        if not chunk:
            break
        buf += chunk
    os.close(r)
    os.waitpid(pid, 0)
    res = json.loads(buf) if buf else {"error": "no answer from child"}
    if isinstance(res, dict):
        raise RuntimeError("predict failed at Z=%d N=%d: %s" % (z, n, res["error"]))
    return [tuple(c) for c in res]


def calib_table(recs, ctx, threshold):
    """recs: (A, pit, normal score, |x-mean|/sd, own coverage at 1,2,3 sd); ctx: number of
    usual cells already decoded when the nuclide was predicted."""
    recs = [r + (c,) for r, c in zip(recs, ctx)]
    groups = [("all", lambda r: True), ("light A<40", lambda r: r[0] < 40),
              ("medium 40<=A<150", lambda r: 40 <= r[0] < 150),
              ("heavy A>=150", lambda r: r[0] >= 150),
              ("normal context", lambda r: r[5] >= threshold),
              ("thin context", lambda r: r[5] < threshold)]
    out = []
    for label, keep in groups:
        g = [r for r in recs if keep(r)]
        k = len(g)
        if not k:
            continue
        row = {"group": label, "n": k,
               "deciles": [sum(1 for r in g if min(9, int(r[1] * 10)) == d) for d in range(10)]}
        for j, lev in enumerate((1, 2, 3)):
            row["central%d" % lev] = sum(1 for r in g if abs(r[2]) <= lev) / k
            row["sd%d" % lev] = sum(1 for r in g if r[3] <= lev) / k
            row["sd%d_expected" % lev] = sum(r[4][j] for r in g) / k
        exp = k / 10.0
        row["chi2_deciles"] = sum((c - exp) ** 2 / exp for c in row["deciles"])
        row["rms_normal_score"] = math.sqrt(sum(r[2] ** 2 for r in g) / k)
        out.append(row)
    return out


def zstats(rows):
    zs = [r["z"] for r in rows]
    k = len(zs)
    if not k:
        return {"n": 0}
    return {"n": k, "median_z": statistics.median(zs), "mean_z": sum(zs) / k,
            "rms_z": math.sqrt(sum(z * z for z in zs) / k),
            "within1": sum(1 for z in zs if abs(z) <= 1) / k,
            "within2": sum(1 for z in zs if abs(z) <= 2) / k,
            "within3": sum(1 for z in zs if abs(z) <= 3) / k,
            "median_abs_diff_keV": statistics.median(abs(r["diff"]) for r in rows),
            "median_diff_keV": statistics.median(r["diff"] for r in rows),
            "median_spread_keV": statistics.median(r["spread"] for r in rows),
            "median_estimate_sigma_keV": statistics.median(r["esig"] for r in rows)}


def main(argv):
    if len(argv) < 2 or argv[1].startswith("-"):
        print(__doc__)
        return 2

    def opt(flag, default=None):
        return argv[argv.index(flag) + 1] if flag in argv else default

    model_path = argv[1]
    est_path = opt("--estimated", os.path.join(HERE, "estimated.csv"))
    t0 = time.time()
    with open(model_path, encoding="utf-8") as fh:
        src = fh.read()
    static_check(src)
    rows = load_data(opt("--data")) if opt("--data") else load_data()
    n = len(rows)
    mod = load_model(src, model_path)
    side = [(z, nn, sg) for z, nn, _, sg in rows]
    perm = [int(i) for i in mod.order(list(side))] if hasattr(mod, "order") else list(range(n))
    if sorted(perm) != list(range(n)):
        raise SystemExit("order() must return a permutation of range(n)")

    # ---- nuclides outside the table, and when to ask the fresh-state query
    est = []
    with open(est_path, newline="") as fh:
        for r in csv.DictReader(fh):
            est.append((int(r["Z"]), int(r["N"]), float(r["mass_excess_keV"]), float(r["sigma_keV"])))
    sig = {(z, nn): sg for z, nn, _, sg in rows}
    pos = {(rows[i][0], rows[i][1]): t for t, i in enumerate(perm)}
    query, trigger = {}, {}
    for z, nn, e, es in est:
        if (z, nn) in sig:
            raise SystemExit("estimated.csv holds a measured nuclide: Z=%d N=%d" % (z, nn))
        dist = {k: abs(k[0] - z) + abs(k[1] - nn) for k in sig}
        steps = min(dist.values())
        near = [k for k, d in dist.items() if d == steps]
        inwin = [(z + dz, nn + dn) for dz, dn in WINDOW if (z + dz, nn + dn) in sig]
        query[(z, nn)] = (steps, statistics.median(sig[k] for k in near))
        trigger.setdefault(max(pos[k] for k in (inwin or near)), []).append((z, nn))

    # ---- replay of the measured table, with the PIT of every measured value
    known = {}
    view = types.MappingProxyType(known)
    recs, masks, abserr, fresh, failed, dbits = [], [], [], {}, {}, 0.0
    for t, i in enumerate(perm):
        z, nn, x, sg = rows[i]
        comps = _components(mod.predict(z, nn, sg, view))
        m, sd = moments(comps, sg)
        lo, hi = tails(x, comps, sg)
        own = [tails(m + k * sd, comps, sg)[0] - tails(m - k * sd, comps, sg)[0] for k in (1, 2, 3)]
        recs.append((z + nn, lo, normal_score(lo, hi), abs(x - m) / sd, own))
        masks.append([(z + dz, nn + dn) in known for dz, dn in WINDOW])
        abserr.append(abs(x - m))
        dbits += bits_for(x, sg, comps)
        known[(z, nn)] = x
        for q in trigger.get(t, ()):
            try:
                fresh[q] = ask(mod, q[0], q[1], query[q][1], view)
            except RuntimeError as e:  # a model may refuse nuclides outside the table
                failed[q] = str(e)
    t_replay = time.time() - t0
    usual = [j for j in range(len(WINDOW)) if 2 * sum(mk[j] for mk in masks) >= n]
    ctx = [sum(mk[j] for j in usual) for mk in masks]
    threshold = pct(ctx, 0.10)
    threshold_all = pct([sum(mk) for mk in masks], 0.10)
    calib = calib_table(recs, ctx, threshold)

    # ---- queries outside the table, each in its own child process
    out = []
    for z, nn, e, es in est:
        steps, sg = query[(z, nn)]
        if (z, nn) in failed:
            continue
        try:
            comps = ask(mod, z, nn, sg, view)
        except RuntimeError as e:
            failed[(z, nn)] = str(e)
            continue
        m, sd = moments(comps)
        h = half68(comps)
        lo, hi = tails(e, comps, es)
        cells = [(z + dz, nn + dn) in known for dz, dn in WINDOW]
        cnt = sum(cells[j] for j in usual)
        fm, fh_ = moments(fresh[(z, nn)])[0], half68(fresh[(z, nn)])
        out.append({"Z": z, "N": nn, "A": z + nn, "pred": m, "spread": h, "sd": sd, "est": e,
                    "esig": es, "steps": steps, "diff": m - e,
                    "z": (m - e) / math.sqrt(h * h + es * es),
                    "z_pit": -normal_score(lo, hi), "count": cnt, "count_all": sum(cells),
                    "fresh_pred": fm, "fresh_spread": fh_,
                    "fresh_z": (fm - e) / math.sqrt(fh_ * fh_ + es * es),
                    "populated": int(sum(cells) >= threshold_all),
                    "normal": int(cnt >= threshold), "side": "n-rich" if any(
                        k[0] == z and k[1] < nn for k in known) and not any(
                        k[0] == z and k[1] > nn for k in known) else "p-rich" if any(
                        k[0] == z and k[1] > nn for k in known) and not any(
                        k[0] == z and k[1] < nn for k in known) else "other",
                    "sigma_passed": sg, "components": comps})
    seconds = time.time() - t0

    if opt("--out"):
        with open(opt("--out"), "w", newline="") as fh:
            w = csv.writer(fh)
            w.writerow(["Z", "N", "A", "prediction_keV", "spread_keV", "estimate_keV",
                        "estimate_sigma_keV", "steps_from_measured"])
            for r in out:
                w.writerow([r["Z"], r["N"], r["A"], "%.1f" % r["pred"], "%.1f" % r["spread"],
                            "%g" % r["est"], "%g" % r["esig"], r["steps"]])
    if opt("--detail"):
        with open(opt("--detail"), "w", newline="") as fh:
            w = csv.writer(fh)
            w.writerow(["nuclide", "Z", "N", "A", "prediction_keV", "spread_keV",
                        "mixture_sd_keV", "estimate_keV", "estimate_sigma_keV",
                        "steps_from_measured", "usual_cells_measured", "window_measured",
                        "normal_context", "populated", "side", "z", "z_from_pit",
                        "fresh_prediction_keV", "fresh_spread_keV", "fresh_z",
                        "sigma_passed_keV", "components"])
            for r in out:
                w.writerow([name(r["Z"], r["N"]), r["Z"], r["N"], r["A"], "%.1f" % r["pred"],
                            "%.1f" % r["spread"], "%.1f" % r["sd"], "%g" % r["est"],
                            "%g" % r["esig"], r["steps"], r["count"], r["count_all"],
                            r["normal"], r["populated"], r["side"],
                            "%.3f" % r["z"], "%.3f" % r["z_pit"], "%.1f" % r["fresh_pred"],
                            "%.1f" % r["fresh_spread"], "%.3f" % r["fresh_z"],
                            "%g" % r["sigma_passed"],
                            " ".join("%.4g:%.1f:%.1f" % c for c in r["components"])])

    by_steps = {}
    for label, keep in [("1", lambda s: s == 1), ("2", lambda s: s == 2), ("3", lambda s: s == 3),
                        ("4", lambda s: s == 4), ("5+", lambda s: s >= 5)]:
        by_steps[label] = zstats([r for r in out if keep(r["steps"])])
        by_steps[label + " normal"] = zstats([r for r in out if keep(r["steps"]) and r["normal"]])
    norm = [r for r in out if r["normal"]]
    top = sorted(norm, key=lambda r: -abs(r["z"]))[:25]
    summary = {
        "model": os.path.relpath(model_path), "n_measured": n, "n_unmeasured": len(out),
        "n_failed_queries": len(failed), "usual_cells_warning": len(usual) < 4,
        "seconds": round(seconds, 1), "seconds_replay": round(t_replay, 1),
        "median_abs_error_keV": statistics.median(abserr), "data_bits": round(dbits, 1),
        "usual_cells": [WINDOW[j] for j in usual], "usual_threshold": threshold,
        "window_threshold": threshold_all,
        "calibration": calib, "all": zstats(out), "normal_context": zstats(norm),
        "normal_context_fresh_state": zstats([dict(r, z=r["fresh_z"], diff=r["fresh_pred"] - r["est"],
                                                   spread=r["fresh_spread"]) for r in norm]),
        "populated": zstats([r for r in out if r["populated"]]),
        "populated_fresh_state": zstats([dict(r, z=r["fresh_z"], diff=r["fresh_pred"] - r["est"],
                                              spread=r["fresh_spread"]) for r in out if r["populated"]]),
        "all_fresh_state": zstats([dict(r, z=r["fresh_z"], diff=r["fresh_pred"] - r["est"],
                                        spread=r["fresh_spread"]) for r in out]),
        "normal_by_side": {s: zstats([r for r in norm if r["side"] == s])
                           for s in ("n-rich", "p-rich", "other")},
        "by_steps": by_steps,
        "top25_normal_context": [
            {"nuclide": name(r["Z"], r["N"]), "Z": r["Z"], "N": r["N"], "steps": r["steps"],
             "prediction_keV": round(r["pred"], 1), "spread_keV": round(r["spread"], 1),
             "estimate_keV": r["est"], "estimate_sigma_keV": r["esig"],
             "diff_keV": round(r["diff"], 1), "z": round(r["z"], 2)} for r in top],
    }
    if opt("--json"):
        with open(opt("--json"), "w") as fh:
            json.dump(summary, fh, indent=1)

    # ---- plain-text summary
    print("model %s: replay %.1f s, total %.1f s, median |error| on measured %.1f keV, "
          "data bits %.1f (must equal the checker's)"
          % (summary["model"], t_replay, seconds, summary["median_abs_error_keV"], dbits))
    print("\nCalibration on the %d measured nuclides (PIT under mixture blurred by sigma)" % n)
    for c in calib:
        print("%-17s n=%4d deciles %s chi2=%.1f" % (c["group"], c["n"], " ".join(
            "%4d" % d for d in c["deciles"]), c["chi2_deciles"]))
        print("   central 68.27/95.45/99.73%% intervals hold %.1f / %.1f / %.1f %%;  within 1/2/3 "
              "mixture sd: %.1f / %.1f / %.1f %% (model's own expectation %.1f / %.1f / %.1f);"
              " rms normal score %.2f"
              % (tuple(100 * c[k] for k in ("central1", "central2", "central3", "sd1", "sd2",
                                            "sd3", "sd1_expected", "sd2_expected", "sd3_expected"))
                 + (c["rms_normal_score"],)))
    print("\nNormal context: at least %d measured nuclides on the %d usual cells %s; populated: "
          "at least %d on all 24" % (threshold, len(usual), summary["usual_cells"], threshold_all))
    if len(usual) < 4:
        print("WARNING: fewer than 4 usual cells for this decode order; 'normal context' is weak")
    if failed:
        print("WARNING: predict() failed for %d nuclides outside the table, left out below; first: %s"
              % (len(failed), next(iter(failed.values()))))
    print("\nz = (prediction - estimate)/sqrt(spread^2 + sigma_est^2) for %d unmeasured nuclides"
          % len(out))
    hdr = "%-10s %4s %8s %7s %6s %6s %6s %9s %9s %8s %8s" % (
        "subset", "n", "median_z", "rms_z", "<=1", "<=2", "<=3", "med|d|keV", "med d keV",
        "spread", "sig_est")
    print(hdr)

    def line(label, s):
        if not s["n"]:
            return "%-10s %4d" % (label, 0)
        return "%-10s %4d %8.2f %7.2f %6.2f %6.2f %6.2f %9.0f %9.0f %8.0f %8.0f" % (
            label, s["n"], s["median_z"], s["rms_z"], s["within1"], s["within2"], s["within3"],
            s["median_abs_diff_keV"], s["median_diff_keV"], s["median_spread_keV"],
            s["median_estimate_sigma_keV"])
    print(line("all", summary["all"]))
    print(line("normal", summary["normal_context"]))
    print(line("nrm fresh", summary["normal_context_fresh_state"]))
    print(line("populated", summary["populated"]))
    print(line("pop fresh", summary["populated_fresh_state"]))
    print(line("all fresh", summary["all_fresh_state"]))
    for s in ("n-rich", "p-rich", "other"):
        print(line("nrm " + s, summary["normal_by_side"][s]))
    for label in by_steps:
        print(line(label, by_steps[label]))
    print("\n25 largest |z| among normal-context nuclides")
    for t in summary["top25_normal_context"]:
        print("%-6s Z=%3d N=%3d steps=%d pred=%10.1f +-%7.1f est=%9g +-%5g diff=%8.1f z=%6.2f"
              % (t["nuclide"], t["Z"], t["N"], t["steps"], t["prediction_keV"], t["spread_keV"],
                 t["estimate_keV"], t["estimate_sigma_keV"], t["diff_keV"], t["z"]))
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
