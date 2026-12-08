# Rank 24: complete ordinary order 14

Every connected bridgeless simple cubic seed on fourteen ordinary vertices has an eleven-edge acyclic matching after any sixteen distinct links are subdivided once. The implementation uses the [full rank-22 order-14 census](../rank22-o14/README.md), with the weight and witness target changed, and reproduces 509 connected isotypes, 480 of which are bridgeless. Any eligible seed is considered with every one of $\binom{21}{16}=20,349$ marks, so the exact total is 9,767,520. The builder's constructive search uses a finite exhaustive fallback, reached 21 times. The separate verifier independently reconstructs all 9,767,520 induced endpoint graphs, verifies they are forests and checks each by leaf pairing for perfect matchability. This verifies an acyclic matching of eleven edges on each instance.

```sh
set -eu
g++ -O3 -std=c++20 verify.cpp -o verify
g++ -O3 -std=c++20 audit.cpp -o audit
python3 replay.py 2 > fresh.ndjson
cmp all.ndjson fresh.ndjson
```

Run in a fresh directory; the script makes bounded worker directories and does not need stored full witness masks. Ledger SHA-256: `b7646f8f13050c744d588b9f09305ef814c8fbe84711f6447899256948c95f4e`.
