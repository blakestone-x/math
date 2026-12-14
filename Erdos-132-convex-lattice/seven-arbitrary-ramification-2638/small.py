"""A local alternative to the few-distance classification cited in section 5."""
from itertools import product
from runpy import run_path


def capacities(b):
    colors = (1, 2, 4, 3, 6, 5)
    answer = set()
    for sizes in product(range(5), repeat=6):
        if sum(sizes) != b or sum(v != 0 for v in sizes) < (6 if b == 7 else 5):
            continue
        a = dict(zip(colors, sizes))
        y = min(tuple(a[c*i % 7] for i in colors) for c in colors if a[c])
        # local_stream takes as threshold sum(y)+k-1, so put k=1.
        answer.add((y, 1))
    print("local bound", b, "capacities", len(answer))
    return sorted(answer)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions')
    tools = run_path("profiles.py")
    Y = [key for b in (5, 6, 7) for key in capacities(b)]
    for mode, tangent in (("local", True), ("carry", False)):
        tools["emit"]("low-"+mode, tools["local_stream"](Y, tangent))
