#!/usr/bin/env python3
"""Build the public pages of the list from the fleet's files.

    python3 tools/build.py

Reads, for each field: fleet/<field>/candidates.md (round one), referee.jsonl and
revised.md (round two), final.md if present (entries reworded after the precision test),
the precision results precision.json (first reading, two readers) and precision2.json
(third reader, after one repair), and audit.jsonl (the search audit) at the top of this
folder.  Writes LIST.md, fields/<field>.md, index.json, REJECTED.md, ANSWERED.md,
counts.json.
"""
import glob
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import lint  # noqa: E402

ROOT = os.path.normpath(os.path.join(HERE, ".."))
FIELDS = [
    ("cell", "Molecules and cells"),
    ("body", "Medicine and human biology"),
    ("mind", "Brains, minds and behaviour"),
    ("past", "The human past and its texts"),
    ("law", "Law and public rules"),
    ("society", "Economics and society"),
    ("earth", "Earth, climate and living systems"),
    ("matter", "Materials, chemistry and energy"),
    ("built", "Machines, structures and systems"),
    ("code", "Software, computing systems and machine learning"),
]
REACH = {"compute": "computation on public data", "lab": "a laboratory", "campaign": "a campaign"}
CHECK = {"P": "a program", "T": "a public text", "S": "a scoring service", "L": "a laboratory measurement", "O": "an observation, trial or court"}


def read(path):
    p = os.path.join(ROOT, path)
    return open(p, encoding="utf-8").read() if os.path.exists(p) else None


def load(path):
    p = os.path.join(ROOT, path)
    return json.load(open(p)) if os.path.exists(p) else None


def one_line(text):
    return " ".join(text.split())


def load_audit():
    out = {}
    for p in sorted(glob.glob(os.path.join(ROOT, "audit", "*.jsonl"))):
        for r in lint.load_jsonl(p):
            if r and (r.get("ran") or r["id"] not in out):
                out[r["id"]] = r
    return out


THREE = ("Question", "Counts as an answer", "Checker")


def same_three(a, b):
    return all(one_line(a["parts"].get(k, "")) == one_line(b["parts"].get(k, "")) for k in THREE)


def gather():
    prec = load("precision.json") or {"entries": {}}
    prec2 = load("precision2.json") or {"entries": {}}
    audit = load_audit()
    out = []
    for folder, name in FIELDS:
        cand = lint.parse_entries(read("fleet/%s/candidates.md" % folder) or "")
        revised = {e["id"]: e for e in lint.parse_entries(read("fleet/%s/revised.md" % folder) or "")}
        final = dict(revised)
        final.update({e["id"]: e for e in lint.parse_entries(read("fleet/%s/final.md" % folder) or "")})
        ref = {}
        p = os.path.join(ROOT, "fleet/%s/referee.jsonl" % folder)
        if os.path.exists(p):
            ref = {r["id"]: r for r in lint.load_jsonl(p) if r}
        rows = []
        for c in cand:
            i = c["id"]
            r = ref.get(i)
            e = final.get(i)
            row = {"id": i, "field": folder, "field_name": name, "title": (e or c)["title"],
                   "referee": r, "entry": e, "status": "draft", "why_out": "", "wording": "",
                   "audit": audit.get(i)}
            if r is None:
                row["status"] = "draft"
            elif r["verdict"] == "reject" or e is None:
                row["status"] = "rejected"
                row["why_out"] = "referee: %s" % (r.get("reason") or "withdrawn")
            else:
                err, _ = lint.check_entry(e)
                p1 = prec["entries"].get(i)
                if err:
                    row["status"], row["why_out"] = "rejected", "form: " + err[0]
                elif p1 is None or p1.get("read", 0) < 5:
                    row["status"] = "refereed"
                else:
                    d1 = [c1 for c1 in p1["cases"] if not c1.get("agreed_credit", c1["agreed"])]
                    label = [c1 for c1 in p1["cases"] if c1.get("agreed_credit", c1["agreed"]) and not c1["agreed"]]
                    p2 = prec2["entries"].get(i)
                    reread = p2 is not None and p2.get("read", 0) >= 5
                    changed = i in revised and not same_three(revised[i], e)
                    first = "two blind readers agreed with the referee's key on %d of 5 test cases" % (5 - len(d1))
                    if label:
                        first += (", on %d of those differing only over which of the two no-credit labels "
                                  "the entry implies" % len(label))
                    if len(d1) >= 2:
                        row["status"] = "rejected"
                        row["why_out"] = "wording: %d of 5 test cases disputed at first reading" % len(d1)
                    elif not d1 and not changed:
                        row["status"] = "admitted"
                        row["wording"] = first
                    elif not reread:
                        row["status"] = "disputed"
                    elif p2.get("disputed_credit", p2["disputed"]) == 0:
                        row["status"] = "admitted"
                        why = "the entry was repaired once" if d1 else "the entry was updated after the search audit"
                        row["wording"] = "%s; %s, and a third reader then agreed on 5 of 5" % (first, why)
                    else:
                        row["status"] = "rejected"
                        row["why_out"] = ("wording: still disputed after one repair" if d1
                                          else "wording: disputed after the update that followed the search audit")
            a = row["audit"]
            if a and a.get("finding") == "answered" and row["status"] != "rejected":
                row["status"], row["why_out"] = "answered", "search audit: an answer was found"
            rows.append(row)
        out.append((folder, name, rows))
    return out


def vetting(row):
    r, a = row["referee"], row["audit"]
    risk = r.get("answer_risk", "not judged")
    if a and a.get("ran"):
        found = {"none": "nothing newer found", "newer": "a newer result was reported and the entry was updated",
                 "unclear": "unclear"}.get(a.get("finding"), a.get("finding"))
        aud = "audit search on %s, \"%s\": %s" % (a.get("date", "2026-12-17"), one_line(a["query"]), found)
        if a.get("note") and a.get("finding") != "none":
            aud += " (%s)" % one_line(a["note"]).rstrip(".")
    else:
        aud = "audit search not run (the search allowance ran out)"
    return ("*Vetting.* Referee: %s; risk that an answer already exists judged %s; %s. Sources: the referee "
            "opened and confirmed %d of %d. Wording: %s." % (
                "kept as written" if r["verdict"] == "admit" else "revised", risk, aud,
                r.get("sources_confirmed", 0), r.get("sources_checked", 0), row["wording"]))


def entry_md(row):
    e = row["entry"]
    t = e["tags"]
    out = ["## %s · %s\n" % (e["id"], e["title"]),
           "`kind: %s` `reach: %s` `checker: %s` `cost: %s`\n" % (t["kind"], t["reach"], t["checker"], t["cost"])]
    for label in lint.LABELS:
        out.append("**%s.** %s\n" % (label, e["parts"][label]) if label != "Sources"
                   else "**Sources.**\n%s\n" % e["parts"][label])
    out.append(vetting(row) + "\n")
    return "\n".join(out)


def main():
    data = gather()
    os.makedirs(os.path.join(ROOT, "fields"), exist_ok=True)
    counts = {}
    index = []
    lines = []
    ready = []
    for folder, name, rows in data:
        adm = [r for r in rows if r["status"] == "admitted"]
        counts[folder] = {k: sum(1 for r in rows if r["status"] == k)
                          for k in ("draft", "refereed", "disputed", "admitted", "rejected", "answered")}
        counts[folder]["candidates"] = len(rows)
        page = ["# %s\n" % name,
                "%d open questions, admitted under [the standard](../STANDARD.md). "
                "\"Open\" means: as far as the recorded searches found on the date given in each entry.\n" % len(adm)]
        page += [entry_md(r) for r in adm]
        open(os.path.join(ROOT, "fields", folder + ".md"), "w", encoding="utf-8").write("\n".join(page))
        if adm:
            lines.append("\n## %s\n" % name)
        for r in adm:
            e = r["entry"]
            t = e["tags"]
            item = "- **[%s](fields/%s.md)** · %s. %s `%s` `%s` `%s`" % (
                e["id"], folder, e["title"], one_line(e["parts"]["Question"]), t["kind"], t["reach"], t["checker"])
            lines.append(item)
            if t["reach"] == "compute" and t["checker"] in ("P", "T", "S"):
                ready.append(item)
            index.append({"id": e["id"], "field": folder, "field_name": name, "title": e["title"],
                          "kind": t["kind"], "reach": t["reach"], "checker": t["checker"], "cost": t["cost"],
                          "question": one_line(e["parts"]["Question"]),
                          "counts_as_an_answer": one_line(e["parts"]["Counts as an answer"]),
                          "checker_text": one_line(e["parts"]["Checker"]),
                          "known": one_line(e["parts"]["Known"]), "posed_by": one_line(e["parts"]["Posed by"]),
                          "why_it_matters": one_line(e["parts"]["Why it matters"]),
                          "status": one_line(e["parts"]["Status"]),
                          "sources": [s for _, s in e["sources"]],
                          "vetting": {"referee": r["referee"]["verdict"],
                                      "answer_risk": r["referee"].get("answer_risk"),
                                      "audit": r["audit"],
                                      "nearest": r["referee"].get("nearest"),
                                      "sources_checked": r["referee"].get("sources_checked"),
                                      "sources_confirmed": r["referee"].get("sources_confirmed"),
                                      "wording": r["wording"]}})
    total = len(index)
    head = ["# The list\n",
            "%d open questions outside mathematics, each with a stated way to check a claimed answer. "
            "Full entries are on the field pages; the rule for entry is [STANDARD.md](STANDARD.md).\n" % total,
            "Labels: the kind of question; `reach`, what it takes to produce an answer "
            "(`compute`, `lab`, `campaign`); and the checker (`P` a program, `T` a public text, "
            "`S` a scoring service, `L` a laboratory measurement, `O` an observation, trial or court).\n"]
    if ready:
        head.append("\n## Ready for computation today (%d)\n" % len(ready))
        head.append("An answer can be produced with computers and public data or text, and checked by a "
                    "program, by reading a public text or by a standing scoring service.\n")
        head += ready
        head.append("\n# All questions, by field")
    open(os.path.join(ROOT, "LIST.md"), "w", encoding="utf-8").write("\n".join(head + lines) + "\n")
    json.dump(index, open(os.path.join(ROOT, "index.json"), "w"), indent=1, ensure_ascii=False)
    rej = ["# Not admitted\n",
           "Candidates that did not enter the list, with the reason. A rejection is a finding about the "
           "wording or the state of knowledge, not about the importance of the subject.\n",
           "| Id | Title | Stopped by | Note |", "|---|---|---|---|"]
    for folder, name, rows in data:
        for r in rows:
            if r["status"] == "rejected":
                note = one_line((r["referee"] or {}).get("note", ""))[:300].replace("|", "/")
                rej.append("| %s | %s | %s | %s |" % (r["id"], r["title"].replace("|", "/"), r["why_out"], note))
    open(os.path.join(ROOT, "REJECTED.md"), "w", encoding="utf-8").write("\n".join(rej) + "\n")
    ans = ["# Answered\n",
           "Candidates for which the search audit found an existing answer. They are kept here with the "
           "reference, as the standard requires.\n"]
    for folder, name, rows in data:
        for r in rows:
            if r["status"] == "answered":
                a = r["audit"]
                ans.append("- **%s** · %s. %s %s" % (r["id"], r["title"], one_line(a.get("note", "")), a.get("source", "")))
    early = [r for folder, name, rows in data for r in rows
             if r["status"] == "rejected" and (r["referee"] or {}).get("reason", "").startswith("answered")]
    if len(ans) == 2:
        ans.append("The audit found none: on 17 December 2026 every surviving entry was still open as "
                   "written, as far as one search each could tell.\n")
    if early:
        ans.append("\nFound answered earlier, by a referee rather than by the audit, and refused rather "
                   "than listed here. The reason is in [REJECTED.md](REJECTED.md).\n")
        for r in early:
            ans.append("- **%s** · %s." % (r["id"], r["title"]))
    open(os.path.join(ROOT, "ANSWERED.md"), "w", encoding="utf-8").write("\n".join(ans) + "\n")
    json.dump(counts, open(os.path.join(ROOT, "counts.json"), "w"), indent=1)
    keys = ("candidates", "draft", "refereed", "disputed", "admitted", "rejected", "answered")
    tot = {k: sum(c[k] for c in counts.values()) for k in keys}
    print("field      cand draft refd disp admit rej answered")
    for folder, _ in FIELDS:
        c = counts[folder]
        print("%-10s %4d %5d %4d %4d %5d %3d %4d" % tuple([folder] + [c[k] for k in keys]))
    print("%-10s %4d %5d %4d %4d %5d %3d %4d" % tuple(["TOTAL"] + [tot[k] for k in keys]))
    print("ready for computation: %d" % len(ready))


if __name__ == "__main__":
    main()
