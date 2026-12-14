#!/usr/bin/env python3
"""Original switch/fan roster for 2873; no floating operations."""
from collections import Counter

n = 6
selections = []
for M in range(1 << n):
    if M & (M << 1) or M.bit_count() < 2:
        continue
    selections.append(tuple(j+1 for j in range(n) if M >> j & 1))
assert len(selections) == 14
stats = Counter()
canonical = {}
window_roles = set()

def encode(a,b,h):
    if h in a:
        stats['selected hidden'] += 1
        return
    atoms = tuple(z for j in range(1,n+1) for z in ((j,j) if j == h else (j,)))
    marked_blocks = [[]]
    for j,p in enumerate(atoms):
        if j and (atoms[j-1] == p or atoms[j-1] == b):
            marked_blocks.append([])
        marked_blocks[-1].append(j)
    selected = {atoms.index(j) for j in a}
    symbolic = [None] * len(atoms)
    for block in marked_blocks:
        anchors = [j for j in block if j in selected]
        if anchors and len({j % 2 for j in anchors}) > 1:
            stats['parity conflict'] += 1
            return
        if anchors:
            for j in block:
                symbolic[j] = 'V' if (j-anchors[0]) % 2 else 'A'
        else:
            for j in block:
                symbolic[j] = 'G' if (j-block[0]) % 2 else 'F'
    w = tuple(''.join(u for p,u in zip(atoms,symbolic) if p == j) for j in range(1,n+1))
    for left in (0,1):
        window = w[left:left+5]
        sel = tuple(j-left for j in a if 1 <= j-left <= 5)
        if len(sel) >= 2 and all(z in ('A','V') and z == window[k%2] for k,z in enumerate(window)):
            pair = sel[:2]
            mirror = tuple(6-j for j in reversed(pair))
            window_roles.add(min(pair,mirror))
            stats['window'] += 1
            return
    assert all(u in 'AV' for atom in w for u in atom)
    direct = (w,a,h)
    reverse = (tuple(z[::-1] for z in reversed(w)),tuple(n+1-j for j in reversed(a)),n+1-h if h else 0)
    jac = min(direct,reverse)
    canonical.setdefault(jac,(a,b,h,w))
    stats['new'] += 1

for a in selections:
    encode(a,0,0)
    if len(a) == 3:
        for h in range(1,n+1):
            encode(a,0,h)
        for b in range(1,n):
            encode(a,b,0)
assert stats == {'window':22,'new':12,'parity conflict':12,'selected hidden':12}
assert window_roles == {(1,3),(1,5),(2,4)}
want = (
    ((1,3,5),0,2,('A','VV','A','V','A','V')),
    ((1,3,5),0,4,('A','V','A','VV','A','V')),
    ((1,3,6),0,4,('A','V','A','VA','V','A')),
    ((1,3,6),0,5,('A','V','A','V','AV','A')),
    ((1,3,6),3,0,('A','V','A','A','V','A')),
    ((1,3,6),4,0,('A','V','A','V','V','A')),
)
assert tuple(canonical.values()) == want
print('independent original selections:',len(selections),'full inputs:',sum(stats.values()))
print('window',stats['window'],'parity',stats['parity conflict'],'selected hidden',stats['selected hidden'],'fixed new',stats['new'])
print('local window roles:',sorted(window_roles))
for k,(a,b,h,w) in enumerate(want):
    print(k, ''.join(map(str,a)), 'missing',b,'hidden',h,' / '.join(w))
