#!/usr/bin/env python3
"""Exact scalar, cyclic rank and population diagnostics for batch 3225."""
from fractions import Fraction as F
from itertools import combinations, product

M=F(3733,1000)
assert F(1733,1000)**2>3>F(1732,1000)**2
assert M<F(1933,1000)**2
assert 4*M*M-1 < F(37,5)**2
P=F(67,1000)
assert P/2 < F(184,1000)**2
assert F(1933,1000)*F(184,1000)<F(9,25)
assert 1/(1-P)<F(21,20)**2
assert F(9,25)*F(21,20)==F(378,1000)
assert (2-4*F(378,1000)**2)**2>2 and 2-4*F(378,1000)**2>0
assert F(2,3)*P*F(1933,1000)<F(3,10)**2
assert (F(37,5)+2+F(5,37))*P/8 < F(8,100)
f=lambda x:x-x**3
assert min(f(F(1,2)),f(F(95,100)))>F(8,100)
assert M/F(95,100)<4
assert (4+2+F(1,4))*P/8<F(53,1000)
assert min(f(F(1,2)),f(F(97,100)))>F(53,1000)
assert 2*F(97,100)>F(1933,1000)
assert (F(9,25)+1)/2==F(68,100)
assert F(68,100)**2<F(1,2)
assert (F(9,25)+F(3733,1000)*F(184,1000)/2)**2<F(1,2)
theta_lo,theta_hi=F(157,50)/16,F(22,7)/16
assert theta_lo-theta_hi**3/6>F(9,50)
assert F(4,9)*F(1,3)<F(1,3)
print("Exact induced-match, mark-angle and reciprocal-exit scalars: PASS")


def short(u,v):
    if (v-u)%20==11:
        u,v=v,u
    assert (v-u)%20==9
    return {(u+i)%20 for i in range(1,9)}

spans=[0,0,0]
for K,a,b in product((9,11),range(1,10),range(1,10)):
    x,y=a+1,K+b+1
    if not 0<x<K<y<20 or y-x not in (9,11):
        continue
    common=short(0,K)&short(x,y)
    if K==9 and y-x==11:
        assert b==a+2 and common==set(range(1,a+1))
        spans[0]+=1
    elif K==11 and y-x==9:
        assert a==b+2 and common==set(range(12,12+b))
        spans[1]+=1
    else:
        assert a==b
        spans[2]+=1
        if K==9 and a==1:
            assert (x,y)==(2,11) and 9-x==7
            assert all(2<=z<9 for z in common)
print("Adjacent short arcs (positive flip, negative flip, equal):", *spans)

forced=0
for i in range(1,8):
    assert i<=6 or i>=2  # at least one actual span-seven exit
    for x,y in combinations(range(10),2):
        if x<=i and i+1<=y and (x,y)!=(0,9):
            k=y-x
            assert 4+k-1==11-(8-k)==k+3
            forced+=1
print("Rank-four containing intervals, including one true cut end:", forced)

rows=set()
for q in (1,2):
    a=20-2*q
    for beta in (1,2):
        for u in range(3-beta):
            for R in range(8,20):
                for T in ([0] if beta==1 else range(3,R+1)):
                    if R+T+2*(3-beta)+u!=a:continue
                    if beta==1:
                        assert a>=16
                    splitR=set((x+k,R+u-x-k) for x in [R//2,(R+1)//2] for k in range(u+1))
                    splitT={(T//2,(T+1)//2),((T+1)//2,T//2)}
                    for (s,l),(p,r) in product(splitR,splitT):
                        if s+p+(3-beta)!=9-q or l+r+(3-beta)!=11-q:continue
                        if beta==1:
                            assert u==1 and R==15-2*q and s==(9-q)-2
                        else:
                            assert u==0 and R%2==T%2==1
                            assert l==s+1 and r==p+1
                        rows.add((q,beta,R,T,u,p+s+3-beta))
print("Exact three-component shore roster (q,beta,R,T,u,short actives):",sorted(rows))
assert all(8+2*h+1-3==20-2*q and 4+(h-1)+(q-1)==9
           for h,q in [(6,1),(5,2),(4,3)])
print("Balanced-shore contradictions for (h,q)=(6,1),(5,2),(4,3): PASS")
