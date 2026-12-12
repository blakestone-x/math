"""Independent exact-block census via precomputed distinct partitions."""
from functools import cache

@cache
def blocks(d, bound):
    if d == 0:
        return (0,)
    return tuple((1 << a) | tail
                 for a in range(2, min(d, bound) + 1)
                 for tail in blocks(d - a, a - 1))

@cache
def proof(available, deficit):
    for block in blocks(deficit, deficit):
        if block & available != block:
            continue
        rest = available ^ block
        high = rest & ~((1 << block.bit_length()) - 1)
        legal = True
        while high:
            bit = high & -high
            if not proof(rest ^ bit, bit.bit_length() - 1):
                legal = False
                break
            high ^= bit
        if legal:
            return True
    return False

cases = 0
for N in range(8, 32):
    available = (1 << (N + 1)) - 4
    for b in range(2, N - 5):
        assert not proof(available ^ (1 << b), b - 1), (N, b)
        cases += 1
assert cases == 300
print(f"PASS independent partition-first census: {cases} positions")
