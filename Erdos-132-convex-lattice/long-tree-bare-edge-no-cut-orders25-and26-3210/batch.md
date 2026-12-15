# Batch 3210: no-cut large retained tree with one bare-edge companion

A nonauthor internal mathematical audit and exact computational replay are complete. This is not external peer review.

- Full finite scope: n = 25 or 26, two original edge-bearing components, bare edge plus original diameter tree with retained path order at least eight, no cuts. No minimum or selector premise, and original hidden leaves allowed.
- Separate all-order scope: the same topology with no actual selector and delta <= 2p/3. No all-order high-deficit claim.
- The high-deficit actual profile is one double per full-leg jump, all actual switches marked, no pins or omitted leaves. Eleven strict even chords rule out 23 or more original path edges; original vertex orders 22 and 23 are handled by the row extension, not the cutoff.
- Each exact independent row extension or control has 52,488 masks and max boundary count/excess 16/0. The two public 2375 oracle files are pinned separately with their theorem. No input from 3208 or 3209.
- Replay: sha256sum -c 3210.sha256; python3 -IB rows-extension.py | diff -u rows-replay.txt -; python3 -IB verify.py | diff -u replay.txt -.
