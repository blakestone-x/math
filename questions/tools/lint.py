#!/usr/bin/env python3
"""Form checker for the question list.  Standard: ../STANDARD.md (v1.1).

    python3 tools/lint.py FILE.md [--json out.json]      entries (candidates or revised)
    python3 tools/lint.py --referee FILE.jsonl           referee verdicts
    python3 tools/lint.py --cases FILE.jsonl [--entries FILE.md]   precision-test cases
    python3 tools/lint.py --verdicts FILE.jsonl          blind readers' verdicts

Exit status 1 if there is any error.  Warnings do not fail the file; read them.
"""
import json
import re
import sys

KINDS = {"exists", "all", "value", "record", "predict", "effect", "census", "reconstruct"}
REACH = {"compute", "lab", "campaign"}
CHECKERS = {"P", "T", "S", "L", "O"}
LABELS = ["Question", "Counts as an answer", "Checker", "Known", "Posed by",
          "Why it matters", "Status", "Sources"]
LIMITS = {"Question": 60, "Counts as an answer": 100, "Checker": 80, "Known": 100,
          "Posed by": 50, "Why it matters": 35, "Status": 70}
VERDICTS = {"YES", "NO", "PARTIAL", "NOTHING", "UNCLEAR"}
REASONS = {"answered", "ambiguous", "uncheckable", "unsourced", "trivial", "out-of-scope",
           "duplicate", "not-wanted", "arbitrary-threshold"}
HEAD = re.compile(r"^## ([A-Z]+-\d{2}) · (.+?)\s*$")
TAG = re.compile(r"`(kind|reach|checker|cost): ([^`]+)`")
LINK = re.compile(r"https?://\S+|doi:10\.\S+|arXiv:\d{4}\.\d{4,5}")
SEEN = re.compile(r"\(seen: (page|search|memory)\)\s*$")
VAGUE = re.compile(r"\b(understand\w*|explain\w*|elucidat\w*|role of|mechanisms? of|"
                   r"significant\w*|substantial\w*|meaningful\w*|robust\w*|efficient\w*|"
                   r"better|improv\w*|novel)\b", re.I)
REVIEW = re.compile(r"gain.of.function|transmissib|virulen|bioweapon|nerve agent|"
                    r"\bexploit\w*|zero.day|\bevad\w*|undetect\w*|weapon", re.I)


def words(text):
    return len(re.findall(r"\S+", text))


def parse_entries(text):
    """Return a list of entries: dict(id, title, tags, parts{label: text}, sources[list], line)."""
    entries, cur = [], None
    for i, line in enumerate(text.split("\n"), 1):
        m = HEAD.match(line)
        if m:
            cur = {"id": m.group(1), "title": m.group(2), "line": i, "body": []}
            entries.append(cur)
        elif line.startswith("## ") or line.startswith("# "):
            cur = None
        elif cur is not None:
            cur["body"].append(line)
    for e in entries:
        body = "\n".join(e.pop("body"))
        e["tags"] = dict(TAG.findall(body.split("**Question.**")[0]))
        parts, order = {}, []
        marks = [(m.start(), m.end(), m.group(1)) for m in
                 re.finditer(r"^\*\*([A-Z][A-Za-z ]+)\.\*\*", body, re.M)]
        for j, (a, b, label) in enumerate(marks):
            end = marks[j + 1][0] if j + 1 < len(marks) else len(body)
            parts[label] = body[b:end].strip()
            order.append(label)
        e["parts"], e["order"] = parts, order
        src = []
        for ln in parts.get("Sources", "").split("\n"):
            m = re.match(r"\s*(\d+)\.\s+(.*\S)\s*$", ln)
            if m:
                src.append((int(m.group(1)), m.group(2)))
        e["sources"] = src
    return entries


def check_entry(e):
    err, warn = [], []
    if len(e["title"]) > 70:
        err.append("title longer than 70 characters")
    t = e["tags"]
    for k, allowed in (("kind", KINDS), ("reach", REACH), ("checker", CHECKERS)):
        if t.get(k) not in allowed:
            err.append("tag %s must be one of %s (got %r)" % (k, sorted(allowed), t.get(k)))
    if not t.get("cost") or len(t["cost"]) > 60:
        err.append("tag cost missing or longer than 60 characters")
    if e["order"] != LABELS:
        err.append("paragraphs must be exactly, in order: %s (got %s)" % (LABELS, e["order"]))
    p = e["parts"]
    for label, lim in LIMITS.items():
        n = words(p.get(label, ""))
        if n == 0:
            err.append("%s is empty" % label)
        elif n > lim:
            err.append("%s has %d words, limit %d" % (label, n, lim))
    q = p.get("Question", "")
    if q and not q.rstrip().endswith("?"):
        err.append("Question must end with a question mark")
    for label in ("Question", "Counts as an answer"):
        for m in VAGUE.finditer(p.get(label, "")):
            warn.append("%s uses %r: give the test or the number instead" % (label, m.group(0)))
    counts = " ".join(p.get("Counts as an answer", "").split())
    if "Partial" not in counts and "partial credit" not in counts.lower():
        err.append('Counts as an answer must say "Partial: ..." or "No partial credit."')
    st = p.get("Status", "")
    if not re.search(r"\b20\d\d-\d\d-\d\d\b", st):
        err.append("Status must carry a date (YYYY-MM-DD)")
    if len(re.findall(r'"[^"]{4,}"', st)) < 2:
        err.append("Status must quote at least two search queries")
    src = e["sources"]
    if len(src) < 2:
        err.append("at least two sources")
    nums = [n for n, _ in src]
    if nums != list(range(1, len(src) + 1)):
        err.append("sources must be numbered 1, 2, 3, ...")
    mem = 0
    for n, s in src:
        if not LINK.search(s):
            err.append("source %d has no link (URL, doi:10.... or arXiv:NNNN.NNNNN)" % n)
        m = SEEN.search(s)
        if not m:
            err.append("source %d must end with (seen: page), (seen: search) or (seen: memory)" % n)
        elif m.group(1) == "memory":
            mem += 1
    if mem > 1:
        err.append("at most one source may be (seen: memory)")
    text = " ".join(p.get(k, "") for k in LABELS[:-1])
    for m in re.finditer(r"\[(\d+)\]", text):
        if int(m.group(1)) not in nums:
            err.append("reference [%s] has no source" % m.group(1))
    if not re.search(r"\[\d+\]", p.get("Known", "")):
        err.append("Known must cite at least one source as [n]")
    whole = e["title"] + " " + " ".join(p.values())
    for m in REVIEW.finditer(whole):
        warn.append("coordinator review: the word %r appears; check the entry is within scope" % m.group(0))
    return err, warn


def lint_entries(path, dump=None):
    text = open(path, encoding="utf-8").read()
    entries = parse_entries(text)
    bad = 0
    seen = set()
    for e in entries:
        err, warn = check_entry(e)
        if e["id"] in seen:
            err.append("duplicate id")
        seen.add(e["id"])
        e["errors"], e["warnings"] = err, warn
        for x in err:
            print("ERROR  %s (line %d): %s" % (e["id"], e["line"], x))
        for x in warn:
            print("warn   %s: %s" % (e["id"], x))
        bad += bool(err)
    heads = len(re.findall(r"^## ", text, re.M))
    if heads != len(entries):
        print("ERROR  %d headings start with '## ' but only %d match '## FIELD-NN · Title'" % (heads, len(entries)))
        bad += 1
    print("%s: %d entries, %d with errors" % (path, len(entries), bad))
    if dump:
        json.dump(entries, open(dump, "w"), indent=1)
    return bad == 0


def load_jsonl(path):
    rows = []
    for i, line in enumerate(open(path, encoding="utf-8"), 1):
        if line.strip():
            try:
                rows.append(json.loads(line))
            except ValueError as ex:
                print("ERROR  line %d is not JSON: %s" % (i, ex))
                rows.append(None)
    return rows


def lint_referee(path):
    ok = True
    for i, r in enumerate(load_jsonl(path), 1):
        if r is None:
            ok = False
            continue
        e = []
        if not re.match(r"^[A-Z]+-\d{2}$", str(r.get("id", ""))):
            e.append("id")
        if r.get("verdict") not in ("admit", "revise", "reject"):
            e.append("verdict must be admit, revise or reject")
        if r.get("verdict") == "reject" and r.get("reason") not in REASONS:
            e.append("reason must be one of %s" % sorted(REASONS))
        if r.get("verdict") != "reject":
            if r.get("answer_risk") not in ("low", "medium", "high"):
                e.append("answer_risk must be low, medium or high")
            if not isinstance(r.get("audit_query"), str) or len(r["audit_query"].split()) < 3:
                e.append("audit_query: one web query of at least three words")
        if not isinstance(r.get("searched", []), list):
            e.append("searched: a list of the queries you ran (may be empty)")
        for k in ("nearest", "note"):
            if not isinstance(r.get(k), str) or not r[k].strip():
                e.append("%s: a sentence" % k)
        for k in ("sources_checked", "sources_confirmed"):
            if not isinstance(r.get(k), int):
                e.append("%s: an integer" % k)
        for x in e:
            print("ERROR  row %d (%s): %s" % (i, r.get("id"), x))
        ok = ok and not e
    print("%s: %s" % (path, "ok" if ok else "errors"))
    return ok


def lint_cases(path, entries_path=None):
    ok = True
    by = {}
    for i, r in enumerate(load_jsonl(path), 1):
        if r is None:
            ok = False
            continue
        e = []
        if r.get("n") not in (1, 2, 3, 4, 5):
            e.append("n must be 1..5")
        if r.get("key") not in VERDICTS - {"UNCLEAR"}:
            e.append("key must be YES, NO, PARTIAL or NOTHING")
        if not isinstance(r.get("case"), str) or not 12 <= words(r["case"]) <= 90:
            e.append("case: 12 to 90 words")
        if not isinstance(r.get("borderline"), bool):
            e.append("borderline: true or false")
        if not isinstance(r.get("why"), str) or not r["why"].strip():
            e.append("why: one sentence")
        for x in e:
            print("ERROR  row %d (%s): %s" % (i, r.get("id"), x))
        ok = ok and not e
        by.setdefault(r.get("id"), []).append(r)
    for k, rows in by.items():
        if sorted(r.get("n") for r in rows) != [1, 2, 3, 4, 5]:
            print("ERROR  %s: needs exactly the cases n = 1..5" % k)
            ok = False
        if sum(1 for r in rows if r.get("borderline") is True) < 2:
            print("ERROR  %s: at least two borderline cases" % k)
            ok = False
        if len({r.get("key") for r in rows}) < 2:
            print("ERROR  %s: the five keys must not all be the same verdict" % k)
            ok = False
    if entries_path:
        ids = {e["id"] for e in parse_entries(open(entries_path, encoding="utf-8").read())}
        for k in sorted(ids - set(by)):
            print("ERROR  %s: entry has no cases" % k)
            ok = False
        for k in sorted(set(by) - ids):
            print("ERROR  %s: cases for an entry that is not in %s" % (k, entries_path))
            ok = False
    print("%s: %d entries with cases, %s" % (path, len(by), "ok" if ok else "errors"))
    return ok


def lint_verdicts(path):
    ok = True
    for i, r in enumerate(load_jsonl(path), 1):
        if r is None:
            ok = False
            continue
        e = []
        if r.get("n") not in (1, 2, 3, 4, 5):
            e.append("n must be 1..5")
        if r.get("verdict") not in VERDICTS:
            e.append("verdict must be one of %s" % sorted(VERDICTS))
        if r.get("verdict") == "UNCLEAR" and not str(r.get("note", "")).strip():
            e.append("UNCLEAR needs a note saying what the text leaves open")
        for x in e:
            print("ERROR  row %d (%s): %s" % (i, r.get("id"), x))
        ok = ok and not e
    print("%s: %s" % (path, "ok" if ok else "errors"))
    return ok


def main(argv):
    if len(argv) < 2:
        print(__doc__)
        return 2
    if argv[1] == "--referee":
        return 0 if lint_referee(argv[2]) else 1
    if argv[1] == "--cases":
        ent = argv[argv.index("--entries") + 1] if "--entries" in argv else None
        return 0 if lint_cases(argv[2], ent) else 1
    if argv[1] == "--verdicts":
        return 0 if lint_verdicts(argv[2]) else 1
    dump = argv[argv.index("--json") + 1] if "--json" in argv else None
    return 0 if lint_entries(argv[1], dump) else 1


if __name__ == "__main__":
    sys.exit(main(sys.argv))
