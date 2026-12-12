from itertools import combinations
from sympy import Symbol,Poly,QQ,cancel,factor_list
q=Symbol('q');D=q*q-q+1;h=2*q-1
# Anchor j has coordinates (C_j/(2D), sqrt(3)*E_j/(4D)).
b=2*D-3;c=D-3*q;cm=b-c
C=[D,2*D,D,cm,b,c];E=[-2*D,0,2*D,2*(q-D+1),2*h,2*(q*q-1)]
O=[D,3*D,3*(q-1)**2,(q-2)**2,3,(q+1)**2,3*q*q]
def eq(x,y):return cancel(x-y)==0
assert all(eq(4*x*x+3*y*y,16*D*D) for x,y in zip(C,E))
def d2(i,j):return cancel(((C[i]-C[j])**2/4+3*(E[i]-E[j])**2/16)/(D*D))
assert {d2(i,j) for i,j in combinations(range(6),2)}=={cancel(o/D) for o in O}
root_factors=set()
for e in O+[x-y for x,y in combinations(O,2)]:
    for g,k in factor_list(e)[1]:
        p=Poly(g,q,domain=QQ).monic()
        if p.count_roots():root_factors.add(p.as_expr())
excluded=[q,q-1,q-2,q+1,2*q-1,2*q*q-2*q-1,q*q-4*q+1,q*q+2*q-2]
assert root_factors=={Poly(e,q,domain=QQ).monic().as_expr() for e in excluded}
V=(h*h/D,3*h/(2*D));W=(h*(q+1)/D,3*(q+1)/(2*D))
def norm(P):return P[0]*P[0]/4+P[1]*P[1]/3
assert eq(norm(V),h*h/D) and eq(norm(W),(q+1)**2/D)
assert eq(norm(V)-1,3*q*(q-1)/D) and eq(norm(W)-1,3*q/D)
assert eq(norm((V[0]-W[0],V[1]-W[1])),(q-2)**2/D)
N=(q*q+2*q+4)/D
r1=[O[i]/D for i in (6,0,2,2,0,6)]
r2=[N,O[4]/D,O[0]/D,O[0]/D,O[4]/D,N]
for (X,Y),R in [(V,r1),(W,r2)]:
    assert all(eq(1+norm((X,Y))-(x*X+y*Y)/(2*D),r) for x,y,r in zip(C,E,R))
print('physical q exclusion polynomial and all two-outsider identities verified')
