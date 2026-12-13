"""Independent language and reduced-diagonal audit. Run with the package path."""
from collections import Counter, defaultdict
from itertools import permutations
from pathlib import Path
from sys import argv

if not __debug__:
    raise RuntimeError('Run without -O')
root = Path(argv[1]) if len(argv) > 1 else Path('.')


def read(text):
    title, fields, *rows = text.splitlines()
    letters = fields.split()[2:]
    machine, final = [], set()
    for row in rows:
        source, yes, *dests = map(int, row.split())
        assert source == len(machine) and len(dests) == len(letters)
        if yes:
            final.add(source)
        machine.append({c:r for c,r in zip(letters, dests) if r >= 0})
    return machine, final


plain, strict, decorated = [read(s) for s in
    (root/'automata.txt').read_text().strip().split('\n\n')[1:]]


def accepts(machine, w):
    table, final = machine
    q = 0
    for c in w:
        if c not in table[q]:
            return False
        q = table[q][c]
    return q in final


def num_words(machine, n):
    table, final = machine
    u = Counter({0:1})
    for _ in range(n):
        v = Counter()
        for q, count in u.items():
            for r in table[q].values():
                v[r] += count
        u = v
    return sum(u[q] for q in final)


def best(p):
    # Explicit position and value cuts in decreasing lexicographic order.
    n = len(p)
    for left in range(n, -1, -1):
        if any(p[i] < p[i+1] for i in range(left-1)):
            continue
        for right in range(n-left, -1, -1):
            if any(p[i] < p[i+1] for i in range(n-right, n-1)):
                continue
            arms = p[:left]+p[n-right:]
            mid = p[left:n-right]
            for bottom in range(min(min(arms,default=n),len(mid)), -1, -1):
                for top in range(min(n-1-max(arms,default=-1),len(mid)-bottom), -1, -1):
                    low = [x for x in mid if x < bottom]
                    if low != sorted(low):
                        continue
                    high = [x for x in mid if x >= n-top]
                    if high != sorted(high):
                        continue
                    center = [x for x in mid if bottom <= x < n-top]
                    if center != sorted(center, reverse=True):
                        continue
                    # Merge the row and column directly using the permutation.
                    horizontal = [[] for _ in range(len(center)+1)]
                    vertical = [[] for _ in range(len(center)+1)]
                    j = 0
                    for x in range(n-top-1,bottom-1,-1):
                        if x in center:
                            j += 1
                        else:
                            horizontal[j].append('L' if x in p[:left] else 'R')
                    j = 0
                    for pos,x in enumerate(mid,left):
                        if x in center:
                            j += 1
                        else:
                            a = 'B' if x < bottom else 'T'
                            vertical[j].append(a.lower() if pos == x else a)
                    return 'C'.join(''.join(a+b) for a,b in zip(horizontal, vertical))


for n in range(9):
    canonical, novert = set(), set()
    for p in permutations(range(n)):
        w = best(p)
        if w is None:
            continue
        assert w.upper() not in canonical
        assert accepts(plain,w.upper()) and accepts(decorated,w)
        assert accepts(strict,w.upper()) == (w == w.upper())
        canonical.add(w.upper())
        if w == w.upper():
            novert.add(w)
    assert num_words(plain,n) == num_words(decorated,n) == len(canonical)
    assert num_words(strict,n) == len(novert)
    print('Cuts and accepted language',n,len(canonical),len(novert))


def displacement(mark, other, other_first):
    # Compute the two strict comparisons from the geometric positions.
    col = {'L':-1,'R':1,'C':0,'B':0,'T':0}
    before = col[other] < col[mark] or (col[other] == col[mark] and other_first)
    below = other == 'B' or (other not in 'BT' and not other_first)
    return int(before)-int(below)


def reduced(marks, nmax):
    # For RC, CL, RCL use (outside count minus inside count) for the first
    # constraint. The remaining displacements use geometric comparisons.
    pair = marks.startswith(('RC','CL'))
    lengths = len(marks)
    zero = (0,)*lengths
    table, final = decorated
    transitions = {}
    for src, row in enumerate(table):
        for phase in range(lengths+1):
            out = transitions[src,phase] = []
            for letter,dst in row.items():
                a = letter.upper()
                for chosen in range(1+int(phase < lengths and a == marks[phase])):
                    delta = [0 if chosen and j == phase else displacement(b,a,j >= phase)
                             for j,b in enumerate(marks)]
                    if pair:
                        if phase == 0:
                            active = int(not chosen and a in ('R' if marks[0]=='R' else 'CBT'))
                        elif phase == 1:
                            active = -int(not chosen and a in 'LRC')
                        else:
                            active = int(a in ('CBT' if marks[0]=='R' else 'L'))
                        assert delta[0]-delta[1] == active
                        delta[0] = active
                    out.append((dst,phase+chosen,tuple(delta),int(letter.islower())))
    pop = {(0,0,zero,0):1}
    result = []
    for n in range(nmax+1):
        counts = Counter()
        fresh = defaultdict(int)
        for (src,phase,d,v), weight in pop.items():
            if src in final and phase == lengths and d == zero:
                counts[v] += weight
            if n == nmax:
                continue
            for dst,newphase,inc,dv in transitions[src,phase]:
                if lengths-newphase > nmax-n-1:
                    continue
                nd = tuple(i+j for i,j in zip(d,inc))
                if any(abs(j)>nmax-n-1 for j in nd):
                    continue
                fresh[dst,newphase,nd,v+dv] += weight
        result.append(counts)
        pop = fresh
    return result


from math import comb
bound = 16
census = [Counter() for _ in range(bound+1)]
for marks in ('','L','R','C','RC','CL','RL','RCL'):
    rows = reduced(marks,bound)
    k = len(marks)
    print('Marks',marks or '-', 'totals at 16',sum(rows[-1].values()))
    for n, row in enumerate(rows):
        for vert,count in row.items():
            if 'R' in marks and 'L' in marks:
                assert not vert
            for j in range(k+1):
                census[n][vert+j] += count*comb(k,j)*(-1)**(k-j)
record = (root/'certificate.txt').read_text().split('through n)\n')[1].splitlines()
for n,row in enumerate(census):
    assert [n,sum(row.values()),*(row[k] for k in range(n+1))] == list(map(int,record[n].split()))
print('All 153 fixed-point counts agree through length 16')
