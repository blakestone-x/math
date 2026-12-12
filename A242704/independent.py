"""Replay the finite part using a separate direct scan for every weight."""

from hashlib import sha256

limit = 1 << 19
used = [None] + [bytearray(limit // d + 1) for d in range(1, 20)]
digest = sha256()
d = 1
for i in range(1, 135454):
    x = used[d].find(b'\x00', 1) * d
    assert 0 < x < limit
    for j in range(1, 20):
        if x % j == 0:
            assert not used[j][x // j]
            used[j][x // j] = 1
    digest.update(f'{x}\n'.encode('ascii'))
    d = bin(x).count('1')
assert digest.hexdigest() == (
    "558b2a73718e15e64c30bac04a3b728e61f54b3375c68931cbace930dd45a9d6"
)
print("All 135453 terms agree by SHA256:", digest.hexdigest())
