"""Summarize concatenated graph6, goal, A, B, T rows from layers.cpp."""
import sys
from collections import Counter

if not __debug__:
    raise RuntimeError("Run with assertions enabled")

records = {}
for line in sys.stdin:
    graph, *numbers = line.split()
    goal, a, b, t = map(int, numbers)
    n = ord(graph[0]) - 63
    assert (graph, goal) not in records and goal in (0, 1)
    assert 2 <= n <= 8 and n < a <= b <= t
    records[graph, goal] = (n, a, b, t)

print("order goal cases A<T B<T gap0 gap3 gap6 other")
for n in [*range(2, 9), None]:
    for goal in (0, 1):
        chosen = [(a, b, t) for (graph, k), (order, a, b, t) in records.items()
                  if k == goal and (order == n or n is None)]
        gaps = Counter(t-a for a, b, t in chosen)
        if chosen:
            print(n or "all", ("stack", "clear")[goal], len(chosen),
                  len(chosen)-gaps[0], sum(b < t for a, b, t in chosen),
                  gaps[0], gaps[3], gaps[6],
                  sum(v for k, v in gaps.items() if k not in (0, 3, 6)))
print("graph-goal pairs", len(records))
print("first restricted pass too early", sum(a < t for n, a, b, t in records.values()))
print("last restricted failure too early", sum(b < t for n, a, b, t in records.values()))
