#!/usr/bin/env python3
# Exact finite verification; no external packages.
from itertools import product, permutations, combinations

def counts(M,A,n):
    R=lambda b,u:A[n*u+M[n*u+b]]
    c0=c1=0
    for x,w,y,z in product(range(n),repeat=4):
        a=A[n*x+w]; c=M[n*z+w]
        b=A[n*y+M[n*a+c]]; d=A[n*y+c]
        c0+=R(b,x)!=R(d,x)
        c1+=R(b,a)!=R(d,a)
    return c0,c1

# In a bichain, every assignment of four variables uses at most four
# points, so all relevant relative additive orders are checked.
fail=[set() for _ in range(4)]
for n in range(1,5):
    for order in permutations(range(n)):
        rank={a:i for i,a in enumerate(order)}
        M=tuple(min(x,y) for x,y in product(range(n),repeat=2))
        A=tuple(max(x,y,key=rank.get) for x,y in product(range(n),repeat=2))
        cs=counts(M,A,n)+counts(A,M,n)
        for k,c in enumerate(cs):
            if c: fail[k].add(tuple(i+1 for i in order))
assert fail==[{(4,2,1,3)},{(4,2,1,3)},{(4,1,3,2)},{(4,1,3,2)}]
print("forbidden additive orders E0,E1,E0_dual,E1_dual",*[sorted(f) for f in fail])

# Source Theorem 5.4 witness: eight-element subalgebra of B4^2
# and the quotient by {11,12,21}. Verify table independently.
P=lambda x,y:tuple(min(a,b) for a,b in zip(x,y))
rank={4:0,2:1,1:2,3:3}
T=lambda x,y:tuple(max(a,b,key=rank.get) for a,b in zip(x,y))
L=set(product([1,3],repeat=2)); D=L|set(product([1,2],repeat=2))|{(1,4)}
assert len(D)==8
assert all(f(x,y) in D for f in (P,T) for x,y in product(D,repeat=2))
F={(1,1),(1,2),(2,1)};norm=lambda x:(1,1) if x in F else x
assert all(norm(f(x,u))==norm(f(y,u)) for f in (P,T) for x,y,u in product(F,F,D))
S=sorted({norm(x) for x in D});n=len(S);assert n==6
M,A=[tuple(S.index(norm(f(x,y))) for x,y in product(S,repeat=2)) for f in (P,T)]
assert counts(M,A,n)==(2,0) and counts(A,M,n)==(0,0)
print("source quotient elements",S,"identity violations",counts(M,A,n),counts(A,M,n))

# All meet or join semilattice tables are enumerated as order tables:
# each unordered pair is incomparable or ordered in one direction.
def semilattices(n):
    pairs=list(combinations(range(n),2))
    for rel in product(range(3),repeat=len(pairs)):
        down=[1<<i for i in range(n)]
        for (i,j),r in zip(pairs,rel):
            if r==1:down[j]|=1<<i
            if r==2:down[i]|=1<<j
        if any(down[i]&~down[j] for j in range(n) for i in range(n) if down[j]>>i&1):continue
        table=[]
        for i,j in product(range(n),repeat=2):
            common=down[i]&down[j]
            m=next((a for a in range(n) if down[a]==common),None)
            if m is None:break
            table.append(m)
        if len(table)==n*n:yield tuple(table)
def standard(T,n):
    return min(tuple(p[T[n*ip[i]+ip[j]]] for i,j in product(range(n),repeat=2)) for p in permutations(range(n)) for ip in [[p.index(i) for i in range(n)]])

def bch1violations(M,A,n):
    m=lambda x,y:M[n*x+y];a=lambda x,y:A[n*x+y]
    # (yx+x+z)xz = (yz+x+z)xz (Harding-Romanowska, BCh1).
    return sum(m(a(a(m(y,x),x),z),m(x,z))!=m(a(a(m(y,z),x),z),m(x,z))
               for x,y,z in product(range(n),repeat=3))

for n in range(1,6):
    S=list(semilattices(n));Ms=set(standard(T,n) for T in S)
    B=U=0;pre=[];pending=[]
    for M in Ms:
        m=lambda x,y:M[n*x+y]
        for A in S:
            a=lambda x,y:A[n*x+y]
            if any(m(x,a(x,y))!=a(x,m(x,y)) for x,y in product(range(n),repeat=2)):continue
            B+=1
            us=True;u0=True
            for x,w,y,z in product(range(n),repeat=4):
                v=a(x,w);p=a(y,m(v,m(z,w)));q=a(y,m(z,w))
                if a(v,m(v,p))!=a(v,m(v,q)):us=False;break
                if a(x,m(x,p))!=a(x,m(x,q)):u0=False
            if us:U+=1
            if us and not u0:
                pre.append((M,A))
                if bch1violations(M,A,n)==0:pending.append((M,A))
    assert not pending
    assert len(pre)==int(n==5)
    print("size",n,"labeled semilattices",len(S),"meet isotypes",len(Ms),"Birkhoff",B,"E1",U,"E1 not E0",len(pre),"BCh1 survivors",len(pending))
    if pre: print("unique surviving Birkhoff table violates BCh1 in",bch1violations(*pre[0],n),"assignments")
print("PASS")
