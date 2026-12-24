# Additional exact finite DP replay
Run `node EST-XP-Monotone-Path-DP-Checker-20261224.js`. The checker creates 1500 seeded trials with 5 through 8 vertices, a small monotone skeleton and fixed path endpoint/boundary guesses (rejecting parallel direct edges). Profiles are generated either randomly or by selecting connected-prefix traversals of a known assignment. It compares the two-most-recent-vertex path-state DP with exhaustive path assignments, independently reconstructing each candidate graph and testing every prefix for connectivity. These finite trials are a sanity check for the conditional skeleton DP, not a complete enumeration of arbitrary profiles or substitute for the proof.

4063-byte source SHA256 77854780decbf11fd0a5b5d9f6fe1f336a0ec6d4c1493e2c62a6ceafa4d26dc1.

```json
{
  "tests": 1398,
  "positive": 934,
  "failures": [],
  "totalFailures": 0,
  "seed": 79752528
}
```
