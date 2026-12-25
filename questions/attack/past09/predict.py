"""Cognate reflex prediction for SIGTYP ST2022.

Strictly transductive-free: for each test row we use (a) the dataset's own
training file for the given proportion and (b) ONLY the attested forms printed
on that same test row.  No other test row, no solutions file, no cognates.tsv
(the full wordlist), no external data.

Usage:
  python3 -I predict.py --datapath DIR --outdir DIR --prop 0.10 \
      [--datasets a,b,c] [--config NAME] [--jobs N]
"""
import argparse
import collections
import itertools
import os
import sys
import json

RUN_SRC = os.environ.get("ST2022_SRC")
if RUN_SRC:
    sys.path.insert(0, RUN_SRC)

import numpy as np
from lingpy.align.multiple import Multiple
from lingpy.align.pairwise import nw_align
from lingpy.sequence.sound_classes import prosodic_string, class2tokens
from lingpy.align.sca import get_consensus
from lingrex.util import clean_sound

MISSING = "\u00d8"
GAP = "-"

# ---------------------------------------------------------------- data I/O


def load_cognate_file(path):
    """Same semantics as st2022.load_cognate_file (tab separated, no quoting)."""
    with open(path, encoding="utf-8") as f:
        rows = [line.rstrip("\n").split("\t") for line in f if line.strip("\n")]
    header = rows[0]
    languages = header[1:]
    out = {}
    for row in rows[1:]:
        row = row + [""] * (len(header) - len(row))
        out[row[0]] = {lg: row[i + 1].split() for i, lg in enumerate(languages)}
    return languages, out


def write_cognate_file(languages, data, path):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w", encoding="utf-8") as f:
        f.write("COGID\t" + "\t".join(languages) + "\n")
        for k, v in data.items():
            f.write(str(k))
            for language in languages:
                f.write("\t" + " ".join(v.get(language, [])))
            f.write("\n")


# ------------------------------------------------------------- alignment


def ungap(alignment, languages, proto):
    """Verbatim port of lingrex.util.ungap (used by the official baseline)."""
    pidxs = [i for i, taxon in enumerate(languages) if taxon == proto]
    merges = []
    for i in range(len(alignment[0])):
        col = [row[i] for row in alignment]
        col_rest = [site for j, site in enumerate(col) if j not in pidxs]
        if "-" in col_rest and len(set(col_rest)) == 1:
            merges += [i]
    if not merges:
        return alignment
    new_alms = []
    for row in alignment:
        new_alm = []
        mergeit = False
        started = True
        for j, cell in enumerate(row):
            if j in merges or mergeit:
                mergeit = False
                if not started:
                    if cell == "-":
                        pass
                    else:
                        if not new_alm[-1]:
                            new_alm[-1] += cell
                        else:
                            new_alm[-1] += "." + cell
                else:
                    mergeit = True
                    new_alm += [cell if cell != "-" else ""]
            else:
                started = False
                new_alm += [cell]
        for k, cell in enumerate(new_alm):
            if not cell:
                new_alm[k] = "-"
        new_alms += [new_alm]
    return new_alms


_MSA_CACHE = {}


def _msa_raw(seqs):
    clean = [[s for s in seq if s != GAP] for seq in seqs]
    if len(clean) == 1:
        return [list(clean[0])]
    m = Multiple(clean)
    m.prog_align()
    return [list(a) for a in m.alm_matrix]


def msa(seqs):
    """Progressive MSA; cached on the canonically ordered sequence multiset.

    prog_align output rows follow input order, so we align once in a canonical
    order and permute the rows for every requested order.  This makes the cost
    one MSA per cognate set rather than one per (cognate set, target).
    """
    keyed = sorted(range(len(seqs)), key=lambda i: (tuple(seqs[i]), i))
    canon = tuple(tuple(seqs[i]) for i in keyed)
    hit = _MSA_CACHE.get(canon)
    if hit is None:
        hit = _msa_raw([list(c) for c in canon])
        _MSA_CACHE[canon] = hit
    back = [0] * len(seqs)
    for pos, i in enumerate(keyed):
        back[i] = pos
    return [hit[back[i]] for i in range(len(seqs))]


def prosody_row(alms, seqs):
    try:
        return list(
            get_consensus(
                [
                    class2tokens(prosodic_string(seqs[j], _output="CcV"), alms[j])
                    for j in range(len(seqs))
                ],
                gaps=True,
            )
        )
    except Exception:
        return ["?"] * len(alms[0])


# ------------------------------------------------------------- features


def column_features(cols, idx, langs_order, pros, cfg):
    """cols: list of rows, each row maps language-slot -> sound string."""
    n = len(cols)
    f = []
    row = cols[idx]
    for j, lg in enumerate(langs_order):
        s = row[j]
        if s != MISSING:
            f.append("c%d=%s" % (j, s))
    if cfg["context"]:
        left = cols[idx - 1] if idx > 0 else None
        right = cols[idx + 1] if idx + 1 < n else None
        for j, lg in enumerate(langs_order):
            ls = left[j] if left is not None else "^"
            rs = right[j] if right is not None else "$"
            if ls != MISSING:
                f.append("l%d=%s" % (j, ls))
            if rs != MISSING:
                f.append("r%d=%s" % (j, rs))
    if cfg["startend"]:
        f.append("se=%d" % (0 if idx == 0 else (2 if idx == n - 1 else 1)))
    if cfg["position"]:
        f.append("p=%d" % min(idx, 6))
        f.append("rp=%d" % min(n - 1 - idx, 6))
        f.append("nl=%d" % min(n, 8))
    if cfg["prosody"] and pros is not None and idx < len(pros):
        f.append("pr=%s" % pros[idx])
        if idx > 0:
            f.append("prl=%s" % pros[idx - 1])
        if idx + 1 < len(pros):
            f.append("prr=%s" % pros[idx + 1])
    if cfg["pairs"]:
        present = [(j, row[j]) for j in range(len(langs_order)) if row[j] != MISSING]
        for (j1, s1), (j2, s2) in itertools.combinations(present, 2):
            f.append("cc%d_%d=%s|%s" % (j1, j2, s1, s2))
    return f


DEFAULT_CFG = dict(context=True, startend=True, position=True, prosody=True,
                   pairs=False, C=1.0)


# ------------------------------------------------------------- model


class Predictor(object):
    def __init__(self, languages, training, cfg):
        self.languages = list(languages)
        self.cfg = cfg
        self.training = training
        self.models = {}
        self.prior = {}
        # per-target-language index order of the *other* languages, exactly as
        # the official code does: [l for l in languages if l != target]
        self.order = {t: [l for l in self.languages if l != t] for t in self.languages}

    # -- build per-target training tables ---------------------------------
    def _instances(self, target):
        order = self.order[target]
        X, y = [], []
        for cogid, forms in self.training.items():
            att = [lg for lg in self.languages
                   if forms.get(lg) and " ".join(forms[lg]) != "?"]
            if target not in att or len(att) < 2:
                continue
            others = [lg for lg in att if lg != target]
            seqs = [forms[lg] for lg in others] + [forms[target]]
            langs = others + [target]
            alms = msa(seqs)
            alms = ungap(alms, langs, target)
            seqs_clean = [[s for s in seq if s != GAP] for seq in seqs]
            pros = (prosody_row(alms, seqs_clean[:-1])
                    if self.cfg["prosody"] else None)
            # build per-column dict over `order`
            ncol = len(alms[0])
            cols = []
            for i in range(ncol):
                row = [MISSING] * len(order)
                for j, lg in enumerate(others):
                    row[order.index(lg)] = clean_sound(alms[j][i])
                cols.append(row)
            tgt = [clean_sound(alms[-1][i]) for i in range(ncol)]
            for i in range(ncol):
                X.append(column_features(cols, i, order, pros, self.cfg))
                y.append(tgt[i])
        return X, y

    def fit(self):
        import time
        from sklearn.feature_extraction import DictVectorizer
        from sklearn.linear_model import LogisticRegression
        for target in self.languages:
            t0 = time.time()
            X, y = self._instances(target)
            t1 = time.time()
            if not X:
                continue
            cnt = collections.Counter(y)
            self.prior[target] = cnt.most_common(1)[0][0]
            if len(cnt) < 2:
                self.models[target] = ("const", cnt.most_common(1)[0][0])
                continue
            vec = DictVectorizer(dtype=np.float32)
            Xv = vec.fit_transform([{f: 1 for f in row} for row in X])
            clf = LogisticRegression(
                C=self.cfg["C"], max_iter=500, solver="liblinear")
            clf.fit(Xv, y)
            self.models[target] = ("clf", vec, clf)
            if os.environ.get("ST_VERBOSE"):
                print("    [fit] %-20s rows=%5d feats=%5d cls=%3d align=%.1fs clf=%.1fs"
                      % (target, Xv.shape[0], Xv.shape[1], len(cnt), t1 - t0,
                         time.time() - t1), flush=True)

    # -- prediction --------------------------------------------------------
    def predict_row(self, target, att_langs, att_forms, return_proba=False):
        order = self.order[target]
        alms = msa(att_forms)
        seqs_clean = [[s for s in seq if s != GAP] for seq in att_forms]
        pros = prosody_row(alms, seqs_clean) if self.cfg["prosody"] else None
        ncol = len(alms[0])
        cols = []
        for i in range(ncol):
            row = [MISSING] * len(order)
            for j, lg in enumerate(att_langs):
                if lg in order:
                    row[order.index(lg)] = clean_sound(alms[j][i])
            cols.append(row)
        feats = [column_features(cols, i, order, pros, self.cfg) for i in range(ncol)]
        mdl = self.models.get(target)
        if mdl is None:
            out = [self.prior.get(target, GAP)] * ncol
            if return_proba:
                return out, None, None
            return out
        if mdl[0] == "const":
            out = [mdl[1]] * ncol
            if return_proba:
                return out, None, None
            return out
        _, vec, clf = mdl
        Xv = vec.transform([{f: 1 for f in row} for row in feats])
        if return_proba:
            P = clf.predict_proba(Xv)
            idx = P.argmax(axis=1)
            out = [clf.classes_[i] for i in idx]
            return out, P, list(clf.classes_)
        idx = clf.predict(Xv)
        return list(idx)


def tokens_from_cols(cols):
    out = []
    for cell in cols:
        for part in str(cell).split("."):
            if part and part != GAP and part != MISSING:
                out.append(part)
    return out


# ------------------------------------------------------------- driver


def run_dataset(datapath, dataset, prop, outdir, cfg):
    dsdir = os.path.join(datapath, dataset)
    languages, training = load_cognate_file(
        os.path.join(dsdir, "training-%s.tsv" % prop))
    _, testdata = load_cognate_file(os.path.join(dsdir, "test-%s.tsv" % prop))
    model = Predictor(languages, training, cfg)
    model.fit()
    predictions = collections.defaultdict(dict)
    for cogid, values in testdata.items():
        att_langs, att_forms, target = [], [], None
        for lg in languages:
            v = values.get(lg, [])
            if v and " ".join(v) != "?":
                att_langs.append(lg)
                att_forms.append(v)
            elif " ".join(v) == "?":
                target = lg
        if target is None:
            continue
        if not att_forms:
            predictions[cogid][target] = [model.prior.get(target, "a")]
            continue
        cols = model.predict_row(target, att_langs, att_forms)
        toks = tokens_from_cols(cols)
        if not toks:
            toks = [model.prior.get(target, "a")]
            toks = [t for t in toks if t not in (GAP, MISSING)] or ["a"]
        predictions[cogid][target] = toks
    out = os.path.join(outdir, dataset, "result-%s.tsv" % prop)
    write_cognate_file(languages, predictions, out)
    return dataset, out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--datapath", required=True)
    ap.add_argument("--outdir", required=True)
    ap.add_argument("--prop", default="0.10")
    ap.add_argument("--datasets", default="")
    ap.add_argument("--cfg", default="{}")
    args = ap.parse_args()
    cfg = dict(DEFAULT_CFG)
    cfg.update(json.loads(args.cfg))
    datasets = (args.datasets.split(",") if args.datasets
                else sorted(d for d in os.listdir(args.datapath)
                            if os.path.isdir(os.path.join(args.datapath, d))))
    for ds in datasets:
        _, out = run_dataset(args.datapath, ds, args.prop, args.outdir, cfg)
        print("[i] %s -> %s" % (ds, out), flush=True)


if __name__ == "__main__":
    main()
