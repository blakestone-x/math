"""Direct, inferred, and absent junction witnesses. Python 3.10+, assertions on."""
from collections import Counter,defaultdict
from hashlib import sha256
from fractions import Fraction
from itertools import combinations
from pathlib import Path
import subprocess
import sys

source = Path(__file__).resolve().parent.parent / 'n19-h7-three-pair-strata-1243'
if '--source' in sys.argv:
    source = Path(sys.argv[sys.argv.index('--source') + 1])
assert source.is_dir()
totals = Counter()
bytype = Counter()
residual = Counter()
witnesses = Counter()
index = defaultdict(list)
ledger = []


def rows(script, flag):
    run = subprocess.run([sys.executable, str(source / script), flag],
                         text=True, capture_output=True, check=True)
    for line in run.stdout.splitlines():
        if '|' not in line:
            continue
        yield line.strip().split(' | ')


def parse(words):
    return [tuple(map(int, word)) for word in words.split()]


def check(m, s, t, C, E, G, M, idx, line):
    C = [set(pair) for pair in C]
    active = set(sum(E, ()))
    key = (m, s, t, len(active))
    assert len(C) == 7 and s + sum(map(len, C)) == 17
    assert sum(len(c)==1 for c in C)==s-3
    assert all(len(u & v) <= 1 for u,v in combinations(C, 2))
    assert len(set.union(*C)) == 12 - s - t
    assert len(M)==3
    N = [sorted(v if i==u else u for u,v in G if i in (u,v)) for i in range(7)]
    assert all(len(ns) in (1,2) for ns in N)
    V = [i for i in range(7) if len(N[i])==2]
    assert all(tuple(N[i]) not in G+M for i in V)
    if t:
        double = {v for v in set.union(*C) if sum(v in c for c in C)==2}
        assert len(double)==6 and sum(len(c & double)==2 for c in C)==5
    direct, missing = [], []
    for i in V:
        a,f=N[i]
        for x in C[a] & C[f]:
            for p,q in E:
                if x not in (p,q):
                    continue
                y = q if x == p else p
                if y in C[a] or y in C[f]:
                    continue
                (direct if y in C[i] else missing).append((i,a,f,x,y))
    tag = 'direct' if direct else 'inferred' if missing else 'none'
    totals[key] += 1
    bytype[key,tag] += 1
    witnesses[len(direct),len(missing)] += 1
    if tag=='none':
        residual[key,len(G),len(E)] += 1
        index[key].append(idx)
        ledger.append(f'{idx} | {line}\n')
        if '--residual' in sys.argv:
            print(ledger[-1], end='')
    if '--ledger' in sys.argv:
        print(key, C, E, G, M, direct, missing)


for idx,(e,g,l) in enumerate(rows('incidence.py', '--rows'),1):
    check(1, 3, 1, [(i,i+1) for i in range(7)], parse(e), parse(g), parse(l), idx, " | ".join((e,g,l)))
for idx,(header,e,g,l) in enumerate(rows('strict.py', '--strict-rows'),1):
    b,t,contacts = header.split(' ', 2)
    check(0, 12-int(b), int(t), parse(contacts), parse(e), parse(g), parse(l), idx, " | ".join((header,e,g,l)))

print('(nonvertices, smooth, unsupported, active): total direct inferred none')
for key,n in sorted(totals.items()):
    print(key, n, *(bytype[key,tag] for tag in ('direct','inferred','none')))
print('total', sum(totals.values()),'residual',sum(residual.values()))
print('residual (stratum, outer D count, inner R count):', sorted(residual.items()))
x = Fraction(1,5)
assert 4*6**2 < 3*7**2
assert (1 - 6*x/7)**2 - x < (7*x/2)**2
assert (1 - 2*x)**2 > Fraction(1,3)
assert sum(totals.values())==115547
expected = {
 (0,3,0,8):(53977,1540,5824), (0,3,0,9):(19677,0,420),
 (0,3,1,8):(22862,280,0), (0,3,1,9):(4284,0,0),
 (0,4,0,8):(5175,20,236), (0,4,1,8):(888,40,0),
 (1,3,1,8):(324,0,0)}
assert set(totals)==set(expected)
for key,triple in expected.items():
    assert tuple(bytype[key,tag] for tag in ('direct','inferred','none'))==triple
assert sum(residual.values())==6480

def compress(ids):
    out=[]
    i=0
    while i<len(ids):
        j=i
        while j+1<len(ids) and ids[j+1]==ids[j]+1:
            j+=1
        out.append(str(ids[i]) if j==i else f'{ids[i]}-{ids[j]}')
        i=j+1
    return ' '.join(out)
text=''.join(f'{key} {len(ids)}: {compress(ids)}\n' for key,ids in sorted(index.items()))
print('residual lines SHA-256:',sha256(''.join(ledger).encode()).hexdigest())
assert all(not key[0] and not key[2] for key in index)
idsfile=Path(__file__).with_name('residual-ids.txt')
if '--show-ids' in sys.argv:
    print(text,end='')
else:
    assert text == idsfile.read_text()
