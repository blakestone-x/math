"""Finite checks of summable and relative loss lemmas. Standard library only."""
from itertools import permutations
from fractions import Fraction as Q
from math import factorial

def pattern(t):
    idx={x:i+1 for i,x in enumerate(sorted(t))}
    return tuple(idx[x] for x in t)
def all_patterns(p):
    return {pattern([x for i,x in enumerate(p) if mask>>i&1]) for mask in range(1<<len(p))}
def minbreadth(p):
    return min([len(p)+2]+[j-i+abs(p[j]-p[i]) for i in range(len(p)) for j in range(i+1,len(p))])

parents=children=bad=0
for m in range(1,7):
    for p in permutations(range(1,m+1)):
        old=all_patterns(p)
        D=len(old)
        lengths=sum(map(len,old))
        assert 2*lengths>=m*D
        M={}
        for mask in range(1<<m):
            inds=[i for i in range(1,m+1) if mask>>(i-1)&1]
            key=pattern([p[i-1] for i in inds])
            xs=[0]+inds+[m+1]
            M[key]=min(M.get(key,m+1),max(b-a for a,b in zip(xs,xs[1:])))
        mass=sum(M[tuple(x for x in b if x<len(b))] for b in old if b)
        gain=loss=0
        for g in range(m+1):
            q=p[:g]+(m+1,)+p[g:]
            new=all_patterns(q)
            assert old<=new
            gain+=len(new)-D
            loss+=2*D-len(new)
            if minbreadth(q)<=3:
                bad+=1
                assert 8*len(new)<=7*(1<<(m+1))
            if any(abs(i-g)+m+1-x<=3 for i,x in enumerate(q) if i!=g):
                assert 4*(len(new)-D)<=3*(1<<m)
            children+=1
        assert gain>=lengths+1
        assert loss<=mass
        parents+=1
print("PASS:",parents,"parents,",children,"children,",bad,"short-pair children; mean and gain bounds.")

assert sum(Q(23,32)**j/factorial(j) for j in range(5))>2
assert Q(4,3)**2<2 and Q(3,2)**2>2
R=lambda h: Q(135*(3*h*h+9*h+13),2**h)
for h in range(1,101):
    assert R(h)-R(h+1)==Q(5,2**(h+1))*27*(3*h*h+3*h+1)
    for m in (27*h**3,27*(h+1)**3-1):
        L=m//(2*h)
        assert h*(2*L-1)<=m
        assert Q(L*L,8*m)>=Q(23*h,32)
print("PASS: exponential comparison and 100 telescoping tail identities.")

# Exact fair-walk count, and check of disjoint position bands.
for m in range(27,151):
    L=m//2 # h=1 here
    good={0:1}
    for j in range(1,m+1):
        good={x:good.get(x,0)+good.get(x-1,0)
              for x in range(j+1) if abs(4*x-2*j)<L}
    assert (1<<m)-sum(good.values())<=Q(2**(m+1),2**(L*L//(8*m)))
    for i in range(1,m+1):
        g=next(g for g in range(m+1) if abs(g-(i-1))>=L)
        assert all(not (abs(4*x-2*g)<L and abs(4*x-2*(i-1))<L) for x in range(m+1))
print("PASS: disjoint position bands through m=150.")
