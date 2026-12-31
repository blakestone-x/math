#!/usr/bin/env python3
"""Exact finite-degree CFG-yield diagnostics for the Benso/Worrell proof.
No external libraries. These checks demonstrate the containment-witness step,
not the full algebraic group generator/closure algorithm."""
from fractions import Fraction as F
from itertools import product
from collections import defaultdict
from math import prod

# Small rational matrix algebra, row-major.
def ident(d):
    return tuple(F(int(i==j)) for i in range(d) for j in range(d))
def mm(A, B, d):
    return tuple(sum((A[i*d+k]*B[k*d+j] for k in range(d)),F(0))
                 for i in range(d) for j in range(d))
def kron(A, da, B, db):
    return tuple(A[(i//db)*da+j//db]*B[(i%db)*db+j%db]
                 for i in range(da*db) for j in range(da*db))
def lift(A,d,e):
    ans=[(F(1),)]
    for j in range(1,e+1):
        ans.append(kron(ans[-1],d**(j-1),A,d))
    return tuple(ans)
def mul(U,V,d):
    return tuple(mm(A,B,d**j) for j,(A,B) in enumerate(zip(U,V)))
def flat(U):
    return tuple(x for A in U for x in A)

class Basis:
    def __init__(self):
        self.pivots={}
        self.original=[]
    def add(self,vec,w):
        r=list(flat(vec))
        for k,v in sorted(self.pivots.items()):
            c=r[k]
            if c:
                r=[x-c*y for x,y in zip(r,v)]
        k=next((i for i,x in enumerate(r) if x),None)
        if k is None:return False
        c=r[k];self.pivots[k]=tuple(x/c for x in r)
        self.original.append((vec,w))
        return True

def saturate(P,start,letters,d,e):
    bases={A:Basis() for A in P}
    T={a:((lift(M,d,e),(a,)),) for a,M in letters.items()}
    I=lift(ident(d),d,e)
    rounds=0
    while True:
        rounds+=1
        added=0
        for A,rules in P.items():
            for rule in rules:
                factors=[tuple(bases[t].original) if t in bases else T[t]
                         for t in rule]
                for choice in product(*factors):
                    vec=I;word=()
                    for B,w in choice:
                        vec=mul(vec,B,d);word+=w
                    added+=bases[A].add(vec,word)
        if not added:break
    return bases,rounds

def evaluate(P,start,letters,d,n):
    # Independent length-bounded exact language enumeration; finite alphabets.
    # Not needed for termination of the linear span algorithm.
    L={A:set() for A in P}
    while True:
        cnt=sum(map(len,L.values()))
        for A,rules in P.items():
            for rule in rules:
                factors=[tuple(L[t]) if t in L else ((t,),) for t in rule]
                for choice in product(*factors):
                    w=sum(choice,())
                    if len(w)<=n:L[A].add(w)
        if sum(map(len,L.values()))==cnt:break
    def matrix(w):
        z=ident(d)
        for t in w:z=mm(z,letters[t],d)
        return z
    return [(matrix(w),w) for w in L[start]]

# 1. A genuinely recursive grammar and noncommutative invertible matrices.
#    Dyck one-bracket language S->a S b S | epsilon.
#    Every image lies in SL_2; individual off-diagonal entries need not vanish.
P={'S':[('a','S','b','S'),()]}
letters={'a':tuple(map(F,(1,1,0,1))),'b':tuple(map(F,(1,0,1,1)))}
B,rounds=saturate(P,'S',letters,2,2)
def det2_pol(U):
    # row-major tensor indices for X00 X11 and X01 X10:
    # (0,1),(0,1) -> row 1, col 1; (0,1),(1,0)-> row1,col2.
    return U[2][5]-U[2][6]-U[0][0]
assert all(det2_pol(U)==0 for U,w in B['S'].original)
witness=next(w for U,w in B['S'].original if U[1][1]!=0)
E=evaluate(P,'S',letters,2,10)
assert len(E)==65 # Catalan C0+...+C5
assert all(det2_pol(lift(M,2,2))==0 for M,w in E)
print('PASS Dyck SL2 tensor degree2: span dimension',len(B['S'].original),
      'rounds',rounds,'exact words through length10',len(E),
      'off-diagonal containment witness',''.join(witness))

# 2. Direct construction of singleton-hole tagged grammar for S->aSb | eps
#    and S->aSbS | eps.  L,R are unmarked copies, H follows one hole.
#    For diagonal letter images it is sufficient and much faster to work with
#    monomial coordinates of the 4 entries (U00,U11,V00,V11), using their
#    coordinatewise product. This is the diagonal restriction of the tensor
#    algebra of Section 3.
def tagged(branch):
    if branch:
        return {'L':[('aL','L','bL','L'),()],
                'R':[('aR','R','bR','R'),()],
                'H':[('aL','H','bR','R'),('aL','L','bL','H'),('#',)]}
    return {'L':[('aL','L','bL'),()],
            'R':[('aR','R','bR'),()],
            'H':[('aL','H','bR'),('#',)]}

# degree <= 2 monomial feature tuple; entries rational.
exps=[a for a in product(range(3),repeat=4) if sum(a)<=2]
def feature(v):
    return tuple(prod(x**a for x,a in zip(v,es)) for es in exps)
def val(U,e):
    return U[exps.index(e)]
I=feature(tuple([F(1)]*4))
T={a:feature(tuple(map(F,v))) for a,v in {
    'aL':(2,F(1,2),1,1),'bL':(2,F(1,2),1,1),
    'aR':(1,1,2,F(1,2)),'bR':(1,1,2,F(1,2)),
    '#':(1,1,1,1)}.items()}

def sat_diag(P):
    B={A:Basis() for A in P}
    while True:
        num=0
        for A,rules in P.items():
            for rule in rules:
                factors=[tuple(B[t].original) if t in B else (((T[t],),(t,)),)
                         for t in rule]
                for ch in product(*factors):
                    v=I;w=()
                    for (z,),ww in ch:v=tuple(x*y for x,y in zip(v,z));w+=ww
                    num+=B[A].add((v,),w)
        if not num:return B

def determinant_errors(U):
    return (val(U,(1,1,0,0))-val(U,(0,0,0,0)),
            val(U,(0,0,1,1))-val(U,(0,0,0,0)))
# Candidate subgroup in actual paired (U,V^-1) coords:
# diag torus with relation U=(V^-1)^-1 = V, i.e. U00=V00.
def relation(U):
    return val(U,(1,0,0,0))-val(U,(0,0,1,0))
for branch in [False,True]:
    P=tagged(branch); B=sat_diag(P)
    assert all(determinant_errors(U)==(0,0) for (U,),w in B['H'].original)
    failures=[(w,relation(U)) for (U,),w in B['H'].original if relation(U)]
    if not branch:
        assert not failures
        print('PASS linear recursive cycle containment: dimension',len(B['H'].original),
              'paired torus equality exact')
    else:
        assert failures
        w,error=failures[0]
        assert w.count('#')==1
        assert all(t[-1]=='L' for t in w[:w.index('#')])
        assert all(t[-1]=='R' for t in w[w.index('#')+1:])
        print('PASS branching recursive strict-enlargement witness: dimension',
              len(B['H'].original),'tagged word',' '.join(w),'error',error)
# The first candidate group is the closure generated by
# diag(2,1/2,1/2,2) (a,b context). In the branching grammar there is also
# (ab,epsilon), giving diag(4,1/4,1,1); these two points generate a Zariski
# dense subgroup of the entire split two-dimensional determinant-one diagonal
# torus, since the two independent integer exponent directions form a full-rank
# lattice and 2 has infinite multiplicative order. The verified determinants
# give an exact containment test for that enlarged group.
