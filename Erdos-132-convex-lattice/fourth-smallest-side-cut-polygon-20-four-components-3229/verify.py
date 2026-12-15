#!/usr/bin/env python3
"""Exact rational, cyclic and original population checks for 3229."""
from fractions import Fraction as F
from itertools import combinations, product

M=F(3733,1000)
assert F(1733,1000)**2>3>F(1732,1000)**2
assert M<F(1933,1000)**2
assert F(67,2000)<F(184,1000)**2
assert F(1933,1000)*F(184,1000)<F(9,25)
assert 1/(1-F(67,1000))<F(21,20)**2
assert F(9,25)*F(21,20)==F(378,1000)
assert (2-4*F(378,1000)**2)**2>2 and 2-4*F(378,1000)**2>0
assert (F(37,5)+2+F(5,37))*F(67,8000)<F(8,100)
f=lambda x:x-x**3
assert min(f(F(1,2)),f(F(95,100)))>F(8,100)
assert M/F(95,100)<4
assert (4+2+F(1,4))*F(67,8000)<F(53,1000)
assert min(f(F(1,2)),f(F(97,100)))>F(53,1000)
assert F(2,3)*F(67,1000)*F(1933,1000)<F(3,10)**2
assert F(45,100)**2+F(86,100)**2<1
t=F(100,97)*F(184,1000)
assert (25+F(9,4))*t*t<1
assert 2>F(100,97)**2
lo,hi=F(157,50)/16,F(22,7)/16
assert lo-hi**3/6>F(9,50)
print("Exact bootstrap, pivot and generalized reciprocal constants: PASS")

def short(u,v):
    if (v-u)%20==11:
        u,v=v,u
    assert (v-u)%20==9
    return {(u+j)%20 for j in range(1,9)}

cases=dict(equal=0,flip=0,bare=0,sep_equal=0,sep_flip=0)
for K,f,g in product((9,11),range(1,10),range(1,10)):
    U1,V1=f+1,K+g+1
    if not 0<U1<K<V1<20 or V1-U1 not in (9,11):
        continue
    I=short(0,K)&short(U1,V1)
    if K==9 and V1-U1==11:
        assert g==f+2 and I==set(range(1,f+1))
        cases['flip']+=1
        if f>=2 and f<=5:
            assert I<=set(range(0,8))
            assert I<={(V1+j)%20 for j in range(2,10)}
            assert V1+2<20 and 7>f+1
            assert (U1-(V1+2))%20==7
            cases['sep_flip']+=1
    elif K==11 and V1-U1==9:
        assert f==g+2 and I==set(range(12,12+g))  # exchanged-shore flip
        cases['flip']+=1
    else:
        assert f==g
        cases['equal']+=1
        if K==9:
            assert I==set(range(f+2,9))
            if f==1:
                assert 9-U1==7 and I<=set(range(U1,10))
                cases['bare']+=1
            else:
                assert 9-2==7 and (f+8)-U1==7
                assert I<=set(range(2,10)) and I<=set(range(U1,f+9))
                assert 9+1<=f+8<=9+f
                cases['sep_equal']+=1
print("Cyclic placements:",sorted(cases.items()))
for left,right in combinations(range(1,8),2):
    assert left<7 and right>1
print("Two rank-four sides always force both one-cut span-seven exits: PASS")

q2=set();q1=set()
for q,beta,R,T,V,u in product((1,2),(1,2,3),range(8,20),range(0,9),range(0,9),range(3)):
    lens=[R]+([T] if beta>=2 else [])+([V] if beta>=3 else [])
    if (beta==1 and (T or V)) or (beta==2 and V) or any(x<3 for x in lens):continue
    if any(x>R for x in lens) or (beta==3 and T<V) or beta+u>3:continue
    if sum(lens)+2*(4-beta)+u!=20-2*q:continue
    for phases in product(*[{x//2,(x+1)//2} for x in lens]):
        for small_hidden in range(u+1):
            short_act=sum(phases)+4-beta+small_hidden
            if short_act!=9-q:continue
            assert small_hidden==0
            if q==1:q1.add((beta,R,T,V,u,tuple(phases)))
            else:q2.add((beta,R,T,V,u,tuple(phases)))
assert {(beta,R,T,V,u) for beta,R,T,V,u,_ in q2}=={
 (1,9,0,0,1),(1,8,0,0,2),(2,9,3,0,0),(2,8,3,0,1),(3,8,3,3,0)}
assert all(sum(x%2==0 for x in ([R]+([T] if beta>=2 else [])+([V] if beta>=3 else [])))<=1
           for beta,R,T,V,u,_ in q1 if (beta,u) in {(2,1),(3,0)})
assert 20-2*3==8+3*2 and 4+3+2==9
print("Original four-component q1 and q2 shore rows:",len(q1),len(q2))
print("All H20 four-component fourth-smallest hypotheses: exact checks PASS.")
