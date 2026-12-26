M = (0x1615, 0x7f4f, 0x4c0d, 0xfcff, 0x000c)
n = len(M)
N = 1 << n
def w(a):
    z = 0
    for i, m in enumerate(M):
        k = (a & ((1 << i)-1)) | ((a >> (i+1)) << i)
        z |= ((m >> k) & 1) << i
    return z
W = [w(a) for a in range(N)]
assert W == [15,11,30,30,15,11,14,14,9,9,8,8,10,8,10,8,
             2,2,31,31,11,11,14,14,3,3,14,10,10,8,14,8]
assert all(m not in (0,0xffff) for m in M)
for a in range(N):
    for b in range(a+1,N):
        assert ((a^b) & ~(W[a]^W[b])) != 0
# Independently check actual local deterministic operations.
for f in range(1 << (2*n)):
    count = 0
    for a in range(N):
        rhs = sum(((f >> (2*i+((W[a] >> i)&1)))&1) << i
                  for i in range(n))
        count += int(rhs == a)
    assert count == 1
# Check both possible transparent input values at every party.
for i in range(n):
    for v in range(2):
        assert any(((W[a]>>i)&1)==v and W[a]!=W[a^(1<<i)]
                   for a in range(N) if not ((a>>i)&1))
D = []
for i in range(n):
    d=0
    for a in range(N):
        d |= W[a]^W[a^(1<<i)]
    D.append(d)
assert D == [6,29,27,23,15]
print("PASS: 496 pair constraints, 1024 local maps, 10 robust witnesses")
