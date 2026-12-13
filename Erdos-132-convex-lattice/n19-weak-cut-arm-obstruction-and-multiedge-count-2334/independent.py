"""Independent scale, budget and actual-contact checks for the 2334 audit."""
from collections import Counter
from fractions import Fraction as Q
from math import isqrt
from itertools import combinations, product
assert __debug__
def root(q):
    a=10**12
    x=isqrt(q.numerator*a*a//q.denominator)
    return Q(x,a),Q(x+1,a)
p=Q(159,1000)
Dlo,Dhi=root(1+p)
L,_=root(p*(8-p)*(3*Dlo+1)*(Dlo-1))
margin=8*root(p)[0]-(2-p)*(1+Dhi)+L
assert margin>0
print('strict scale deficit at p=.159, lower margin x10^9:',int(margin*10**9))

def budgets():
    # Enumerate before using the compact space inequality, with actual
    # arm and mark counts and arbitrary leftover singles.
    tab=Counter()
    for beta in range(2,6):
        for f in range(1,6):
            h=f+beta
            for a in range(2*f+3*beta+1,18):
                for u in range(a-2*f-3*beta):
                    L=a-2*f-3*beta-u
                    for r in range(1,h+1):
                        vac=h-r
                        for c in range(2*r,20-a):
                            for g in range(r,c//2+1):
                                for i in range(20-a-c):
                                    for j in range(min(2*vac,19-a-c-i)+1):
                                        # Slot count from one switch per two consecutive
                                        # runs plus two possible legs per vacancy.
                                        full=L+2*vac+4*r+c-g+19-a-c-i+j
                                        if full<=19:continue
                                        for b in range(L+1):
                                            for B in range(2*vac+1):
                                                for missing in range(4*r+1):
                                                    N=full-b-B-missing
                                                    if N<20:continue
                                                    assert 4*beta+2*f+L+2*u+2*i+r+b+B+(g-r)+missing+(c-2*r)<=18
                                                    if beta>=3 and L+2*u>=2:
                                                        assert (beta,f)==(3,1)
                                                    if f!=1 or j-B>vac:continue
                                                    assert N==20 and not(u+b+i+missing+g-r)
                                                    assert j-B==vac
                                                    tab[beta]+=1
    print('one-edge feasible count rows after local full exclusion',sorted(tab.items()))
budgets()

def E(a,b):return frozenset([a,b])
def ordered(L):return {E(a,b) for a,b in combinations(L,2)}
def edges(names):return {E(*s) for s in names.split()}
# Both choices of doubly supported side, both chain directions, every
# monotone two-shore path with at most six additional steps.
rows=0
for length in range(7):
    for mask in product(range(3),repeat=length):
        for rev in [0,1]:
            left=['U','V'];right=['W','R']
            if rev:left,right=right,left
            G=[0];H=[1];units={E(0,1)}
            for k,s in enumerate(mask,1):
                if s!=1:G.append(2*k)
                if s!=0:H.append(2*k+1)
                units.add(E(G[-1],H[-1]))
            units|={E(left[0],H[0]),E(left[1],G[0]),E(right[0],H[-1]),E(right[1],G[-1])}
            if rev:G.reverse();H.reverse()
            ren={G[-1]:'Z',H[-1]:'T'}
            act={E(*(ren.get(a,a) for a in p)) for p in units}|edges('WS NR')
            cyc=['U']+G+['W','N','V']+H+['R','S']
            cyc=''.join(ren.get(s,s) for s in cyc if ren.get(s,s) in set('WNTRSZ'))
            assert 'WNTRSZ' in cyc*2
            for pos in ('WN','RS'):
                highs=act|{E('X',q) for q in pos}
                q=ordered('WNTRSZX')
                assert q&highs==edges('WS NR ZT RZ WT')|{E('X',w) for w in pos}
                assert len(q-highs-edges('WR NS'))==12
                rows+=1
print('actual Cut-F readings',rows)
# Construct the three-double roles directly in either cyclic direction.
cyc='ZWNTRS'
D=edges('ZT WR NS')
for starts,full,other,forbid in [('ZT','ZW TR','WN RS','ZR TW'),('NS','WN RS','ZW TR','NR SW')]:
    for start,third in zip(starts,other.split()):
        step=1 if start in 'ZT' else -1
        letters=[cyc[(cyc.index(start)+k*step)%6] for k in range(6)]
        b,p,k,f,q,o=letters
        assert {E(b,f),E(p,q),E(k,o)}==D
        assert {E(b,p),E(f,q),E(p,k)}==edges(full+' '+third)
        assert {E(b,q),E(p,f)}==edges(forbid)
# Check all placements of K2 (without fixing its index) in the 4-cycle.
table=Counter()
for t in product(range(1,6),repeat=4):
    if t.count(1)!=1 or max(t)<4:continue
    for word in product('FAO',repeat=4):
        r=word.count('O')
        if not r:continue
        if any(ell>=3 and 'F' in (word[k-1],word[k]) for k,ell in enumerate(t)):continue
        a=sum(v+1 for v in t)
        j=word.count('F')+2*word.count('A')
        if a+j+2*r>19:continue
        e=t.index(1)
        around=(word[e-1],word[e])
        assert sorted(t)==[1,2,2,4]
        assert not ('O' in around and 'F' not in around)
        gate='Cut-F' if 'O' in around else '2291' if 'A' in around else 'TWO'
        table[r,gate]+=1
assert sum(table.values())==36
print('terminal ledger with all four K2 placements',sorted(table.items()))
