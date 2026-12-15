#!/usr/bin/env python3
"""Literal active-flank mask/source census for the n=25/26 rank-two row."""
from itertools import combinations, product
from fractions import Fraction as F

assert F(11,5)**2 < 5  # sin^2(pi/10) = (3-sqrt(5))/8 < 1/10
assert (F(97,50)**2-2)**2 > 3 and F(97,50)**2 > 2
assert min(F(1,2)-F(1,2)**3,F(97,100)-F(97,100)**3) > F(9,160)
print('Rank-two exact scalar gates: PASS')


def pair(x, y):
    return tuple(sorted((x, y)))


def word(R, T, h, t, second_pos, second_reverse):
    # Long path starts (p0,p1); fixing this is a global exchange of shores.
    # T, when positive, is the only other multiedge path. Its orientation
    # and position relative to the long path are independent parameters.
    sizes = [R] + ([T] if T else []) + [2] * (h-1-bool(T))
    blocks = []
    for k, r in enumerate(sizes):
        p = [(k, j) for j in range(r)]
        w = [(p[j], p[j+1]) if j % 2 == 0 else (p[j+1], p[j])
             for j in range(r-1)]
        if k == 0 and t >= 0:
            M = (0, R)
            w.insert(t, (p[t], M) if t % 2 == 0 else (M, p[t]))
        if k == 1 and T and second_reverse:
            w = [(y, x) for x, y in w]
        blocks.append(w)
    if T:
        w = blocks.pop(1)
        blocks.insert(second_pos, w)
    return sum(blocks, [])


def active_bounds(w, occupied_index, missing):
    L = len(w)
    cells = w + [(y,x) for x,y in w] + w
    order = list(dict.fromkeys(x for x,y in w)) + list(dict.fromkeys(y for x,y in w))
    D = {pair(*cell) for cell in w}
    assert len(order) == 19

    def step(i):
        return tuple(k for k in (0,1) if cells[i][k] != cells[i+1][k])

    jumps = [i for i in range(L) if len(step(i)) == 2]
    occ = jumps[occupied_index]
    unit_slots = []
    for i in range(L):
        a,b = step(i), step(i+1)
        if len(a) == 2 and i != occ:
            for z in (0,1):
                unit_slots.append(pair(cells[i][z], cells[i+1][1-z]))
        if len(a) == len(b) == 1 and a != b:
            z = a[0]
            unit_slots.append(pair(cells[i][z], cells[i+2][1-z]))
    assert len(unit_slots) == len(set(unit_slots)) and not (D & set(unit_slots))
    U = {m for k,m in enumerate(unit_slots) if k not in missing}
    mates = {x: [y for y in order if pair(x,y) in D] for x in order}

    # For every target immediately outside the high block of x store
    # its actual inner flank. Both ordered directions must allow a pair.
    flanks = {}
    for j,x in enumerate(order):
        line = order[j+1:] + order[:j]
        high = [k for k,y in enumerate(line) if pair(x,y) in D|U]
        assert len(high) == high[-1]-high[0]+1 and high[0] > 0 and high[-1] < len(line)-1
        for out, inside in [(high[0]-1,high[0]),(high[-1]+1,high[-1])]:
            flanks[x,line[out]] = line[inside]

    strip = {pair(cells[occ][z],cells[occ+1][1-z]) for z in (0,1)}

    def candidate(x,y,high_sum):
        if (x,y) not in flanks or (y,x) not in flanks:
            return False
        for A,B in [(x,y),(y,x)]:
            Z = flanks[A,B]
            if pair(A,Z) in U and any(pair(V,B) not in D and
                    (high_sum or pair(V,B) not in U) for V in mates[Z]):
                return False
        return True

    aa = [set(),set()]
    for x,y in combinations(order,2):
        if pair(x,y) not in strip:
            for hs in (0,1):
                if candidate(x,y,hs):
                    aa[hs].add(pair(x,y))

    # Discard only the exact literal local charts in the low sum:
    # reciprocal bare, full-gap actual marked terminal, and actual
    # five consecutive alternating diameter cells with all 3 marks.
    bare, terminal, five = set(),set(),set()

    def full(i):
        return all(pair(cells[i][z],cells[i+1][1-z]) in U for z in (0,1))

    for i in range(L,2*L):
        if len(step(i-1)) == len(step(i)) == 2 and full(i-1) and full(i):
            for z in (0,1):
                bare.add(pair(cells[i-1][z],cells[i+1][1-z]))
        for side in (-1,1):
            gap = min(i-side,i)
            if len(step(gap)) != 2 or not full(gap):
                continue
            a = step(min(i,i+side))
            b = step(min(i+side,i+2*side))
            if len(a) == len(b) == 1 and a != b:
                z = a[0]
                if pair(cells[i][z],cells[i+2*side][1-z]) in U:
                    terminal.add(pair(cells[i-side][z],cells[i+2*side][1-z]))
        st = [step(i+j) for j in range(4)]
        if all(len(x)==1 for x in st) and all(a!=b for a,b in zip(st,st[1:])):
            z = st[0][0]
            p = [cells[i][z],cells[i][1-z],cells[i+1][z],cells[i+2][1-z],
                 cells[i+3][z],cells[i+4][1-z]]
            if all(pair(p[j],p[j+3]) in U for j in range(3)):
                five.add(pair(p[0],p[-1]))
    return (len(aa[0]-bare-terminal-five),len(aa[1]),
            len(unit_slots),len(aa[0]&bare),len(aa[0]&terminal),len(aa[0]&five))


expected = {
 (4,13,0,0,0):(4,2,2),
 (5,8,5,0,0):(40,4,4),
 (5,9,4,0,0):(40,4,4),
 (5,10,3,0,0):(40,4,4),
 (5,10,0,1,0):(40,4,4),
 (5,11,0,0,0):(5,2,2),
 (5,11,0,0,1):(80,5,3),
 (6,8,3,0,0):(60,4,4),
 (6,8,3,0,1):(900,7,5),
 (6,8,0,1,0):(36,4,4),
 (6,8,0,1,1):(540,7,5),
 (6,9,0,0,0):(6,2,2),
 (6,9,0,0,1):(96,5,3),
 (6,9,0,0,2):(720,7,4)
}
rows = {}
raw_overrun = {}
signals = [0,0,0]
for h in (4,5,6):
    for R,T,u in product(range(8,20),[0,3,4,5],(0,1)):
        beta = 1+bool(T)
        if R+T+2*(h-beta)+u != 19 or T > R or beta+u > h-3:
            continue
        for b in range(h-3-beta-u+1):
            k = h,R,T,u,b
            count = maxlo = maxhi = 0
            for t,g,pos,rev in product(range(1,R-1) if u else [-1],range(h),
                                        range(1,h) if T else [1],(False,True) if T else (False,)):
                w = word(R,T,h,t,pos,rev)
                _,_,nslots,*_ = active_bounds(w,g,())
                for mask in combinations(range(nslots),b):
                    lo,hi,_,nb,nt,nf = active_bounds(w,g,mask)
                    count += 1
                    maxlo,maxhi = max(maxlo,lo),max(maxhi,hi)
                    for j,value in enumerate((nb,nt,nf)):
                        signals[j] += value
            rows[k] = count,maxlo,maxhi
            for n in (25,26):
                s=n-21
                jlo=beta+u+b+2
                if jlo > min(s,h-1) or (n==25 and 19-h>14):
                    continue
                init=5+max(maxlo,maxhi)+2*u
                if init+3*s > n:
                    assert n==26 and s==5 and jlo==5 and h==6
                    sworst=0
                    for bad in range(6):
                        sworst=max(sworst,10-bad+min(4,2*bad+(b//2)))
                    assert sworst <= 12
                    assert init+sworst <= n
                    raw_overrun[k] = init+3*s-n
assert rows == expected, (rows,expected)
assert set(raw_overrun)=={(6,8,3,0,1),(6,8,0,1,1),(6,9,0,0,2)}
print("Original profiles and masks (h,R,T,u,b,masks,low-AA,high-AA):")
for k,v in sorted(rows.items()):
    print(*k,*v)
print("Literal chart intersections (bare, terminal, five):", *signals)
print("Masks total:", sum(v[0] for v in rows.values()))
print("All-five-double refined rows:", sorted(raw_overrun.items()))
print("Original rank-two signed totals: PASS")
