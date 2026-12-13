"""Local elapsed times. These do not enter the proof."""

from sys import argv, version
from time import perf_counter
import flint
from evaluate import load_cache, prepared, vector
from check import step, pencil, pivots, exact_data


def clock(f, *args):
    t = perf_counter()
    v = f(*args)
    return perf_counter() - t, v


def previous():
    n, cols = pencil(exact_data())
    return cols, pivots(n, cols)


assert len(argv) == 2
print("Python", version.split()[0], "python-flint", flint.__version__)
ta, (cols, indices) = clock(previous)
tb, blocks = clock(prepared)
tc, Q = clock(load_cache, argv[1])
print("triangular block sizes", *[len(c) for c, V in blocks])
print("elapsed seconds, one shared host, including vector normalization")
print("stage      886 square    triangular+27    cached")
print(f"setup       {ta:.5f}       {tb:.5f}         {tc:.5f}")
for n in [74, 100, 512, 1024]:
    a, v = clock(step, cols, indices, n)
    b, w = clock(vector, n)
    c, x = clock(vector, n, Q)
    assert v == w == x
    print(f"{n:4}        {a:.5f}       {b:.5f}         {c:.5f}")
print("All 4 primitive integer vectors agree, last entry positive.")
