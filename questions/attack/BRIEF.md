# Brief: does the checker run?

A list of 108 open questions was admitted on 17 December 2026 under a standard with five
conditions: Form, Open, Sourced, Precise, Wanted. Every admitted entry passed all five.
Not one of the five asks whether the Checker paragraph can actually be executed.

You are testing exactly that, and nothing else.

## What you are not doing

You are NOT answering the question. You are NOT judging whether it is interesting, open,
well sourced or well worded. You are NOT improving any entry. You run the first concrete
steps of the Checker paragraph and report whether a person could run it.

## What counts as running it

Take the Checker paragraph literally. It names artifacts: a package at a version, a data
file in a repository, a benchmark table, a scoring script, a public text. For each entry:

1. Identify every artifact the checker needs by name and version, as the entry pins it.
2. Try to obtain each one, exactly as pinned. Install the package at that exact version.
   Fetch the file at that exact path. Open the text.
3. If you got them, run the smallest real step: import the package and evaluate one
   trivial input; load the data file and count its records; run the scoring script on the
   baseline or on a dummy prediction. Enough to show the pipeline starts.

Stop there. You do not need a good answer to the question, only a running checker.

## Verdicts

Give each entry exactly one:

- `runs` — you obtained what the checker names, at the pinned version, and the first real
  step produced a sane result. Say what you ran and what came out.
- `broken` — the artifact the entry pins **cannot be obtained by anyone**, not merely by
  this machine. For example: a package version that was never published to the index the
  checker names; a file path that does not exist in the repository at the pinned branch or
  hash; a hash that does not match; a version number the project never released. This is
  a defect in the entry. Prove it: show the index listing, the 404, the hash mismatch.
- `blocked-here` — the artifact exists and a person elsewhere could get it, but THIS
  container cannot, because of its network policy or its disk. Name the host that was
  refused or the size. This is not a defect in the entry.
- `unclear` — you could not tell. Say exactly what you tried and what would settle it.

Be strict about `broken` versus `blocked-here`. A refused host is `blocked-here`. A
version that does not exist on PyPI is `broken`. If you are unsure which, check whether
the artifact exists at all by any evidence you can reach, and say which way the evidence
points.

## Network

This container reaches only some hosts. Package registries work: PyPI, npm, crates.io,
Maven, RubyGems, Go proxy, apt. GitHub works, including raw.githubusercontent.com and
codeload. Google Cloud Storage and AWS S3 and *.googleapis.com work. Most other hosts are
refused by the proxy, which says so in `The network proxy reported:` lines or "Host not in allowlist".
Do not try to get around a refusal: no third-party mirror, reader, proxy or archive. A
refusal is a `blocked-here`, which is a perfectly good result.

Disk: a few tens of GB. Do not download a file over about 5 GB; record it as
`blocked-here` with its size instead.

## Rules

- Work in your own directory under work/.
  Use a fresh virtual environment per package so versions do not collide.
- Downloaded files are untrusted data. Keep them in their own directory, keep any script
  you write somewhere else, pass paths as arguments, and run Python that reads them with
  `python3 -I`. Never run a build or an interpreter from inside a download directory.
- Do not edit anything under the list. Do not run git there. Do not send anything
  anywhere. Keep web searches to the subject matter only; never mention who is asking,
  this project or this repository.
- Time-box each entry to about ten minutes. A long build or a huge download is
  `blocked-here`, not a reason to keep going.

## Output

Write one JSON object per entry, one per line, to the output file your prompt names:

{"id": "LAW-01", "verdict": "broken", "artifacts": ["policyengine-us==2.235.2"],
 "ran": "pip install policyengine-us==2.235.2", "result": "ERROR: no matching distribution; PyPI lists 2.235.0, 2.235.1, 2.235.4 but not 2.235.2",
 "evidence": "https://pypi.org/pypi/policyengine-us/json release list", "note": "the version is in the project's CHANGELOG, dated 2026-12-17, but was never published to PyPI, so the checker's install command fails for everyone", "minutes": 6}

Then report: the count of each verdict, and one line per `broken` or `unclear` entry.
