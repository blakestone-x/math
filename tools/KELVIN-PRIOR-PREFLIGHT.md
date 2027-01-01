# Kelvin exact-commit novelty preflight

A small read-only routing tool for our research pipeline. Run it before
expensive proof search and again before publication to detect work already
present in a locally available canonical Git revision, even when hosted search
indexes have not caught up.

From a local checkout with the current canonical objects already available:

```sh
python3 tools/kelvin-prior-preflight.py --repo . --ref origin/main \
  --baseline <previous-checked-commit> \
  --needle '2612.12345' --needle 'Author–Coauthor' \
  --needle 'alternate theorem title' --sample-limit 20
```

The command does not fetch, modify the repository, or use a web service.
It resolves the revision to an exact commit hash, reports complete match
counts within the scanned scopes, bounded samples, and optional endpoint
diff/ancestry information. Match paths are also compared without punctuation.
For a narrower text screen, pass repeatable `--scope` Git pathspecs.

Inspect the actual matched proofs at that exact commit; check other active
research lanes and the latest canonical head. A zero count is **not** clearance:
the tool cannot identify mathematical equivalence, unindexed PDFs, other
repositories, new preprints, or work that is not checked in. Perform the
separate rolling 90-day and older primary-literature/source-version searches.
Use only distinct new mathematical consequences, not reproduction as output.

## Reproducibility

```sh
cd tools
python3 -W error::ResourceWarning -m unittest -v test_kelvin_prior_preflight
```

Two regression tests, including multiple subprocess checks, passed on
Python 3.12.16 / Git 2.56.1 on 2027-01-01. Tests cover exact old/new commits,
working-tree changes, replacement refs, scopes, binary data, renames,
sampling, and CLI argument validation. This is
a tested workflow aid, **not evidence of a measured increase in discovery
rate**. Repository-local attributes can change binary classification.
