"""Exact finite checks for the critical comparison. No asymptotics inferred."""
from itertools import combinations,permutations,product
from math import factorial,prod
from collections import Counter

def Q(y):
    r=len(y)
    return 2*sum(i*a for i,a in enumerate(y,1))-r*(r+1)*(r+2)//3

def matchings(V):
    if not V:
        yield ()
        return
    for j in range(1,len(V)):
        for M in matchings(V[1:j]+V[j+1:]):
            yield ((V[0],V[j]),)+M

def compression(k,r,f,F,M,inc):
    sig=list(range(k+1))
    for a,b in M:sig[a]=b;sig[b]=a
    A=[i for i in range(1,k+1) if sig[i]!=i]
    L=A[:r]; H=A[r:]
    z=[x-r-j for j,x in enumerate(F,1)]
    E=2*sum(v*v for v in z)+2*sum(j*(f-j)*(z[j]-z[j-1]) for j in range(1,f))
    assert sum((2*x-k-1)**2 for x in F)==f*(f*f-1)//3+2*E
    u=[x-i for i,x in enumerate(L,1)]
    v=[r+f+j-x for j,x in enumerate(H,1)]
    trunc=sum(min(x,r) for x in u+v)
    assert trunc==sum(max(0,-x) for x in z[:r])+sum(max(0,x) for x in z[-r:])
    badL=tuple(x for x in L if sig[x] in L)
    badH=tuple(x for x in H if sig[x] in H)
    p=len(badL)
    assert p==len(badH)
    real={x:sig[x] for x in L if sig[x] in H}
    left=list(matchings(badL));right=list(matchings(badH))
    idx=left.index(tuple((a,b) for a,b in M if a in badL))*len(right)
    idx+=right.index(tuple((a,b) for a,b in M if a in badH))
    assert len(left)*len(right)<=factorial(p)
    artificial=dict(zip(badL,list(permutations(badH))[idx]))
    pi=[H.index((real|artificial)[x])+1 for x in L]
    ideal=sum((i+w-r-1)**2 for i,w in enumerate(pi,1))
    actual=sum((a+b-k-1)**2 for a,b in M)
    assert ideal<=actual+2*r*trunc+p*r*r
    b=[sum(inc[x] for x in H[:j]) for j in range(1,r+1)]
    y=tuple(j+b[j-1] for j in pi)
    assert len(set(y))==r and sorted(y)==[j+x for j,x in enumerate(b,1)]
    d=[sum(inc[:j+1]) for j in range(k+1)]
    gap=2*sum(d[j]*sig[j] for j in range(1,k+1))
    assert gap==sum(inc[j]*2*sum(sig[j:]) for j in range(1,k+1))
    assert gap>=2*sum(i*b[j-1] for i,j in enumerate(pi,1))
    B=k*(k+1)*(k+2)//6+f*(f*f-1)//6
    n=sum((i+d[i])*(sig[i]+d[sig[i]]) for i in range(1,k+1))
    assert n==B+E+actual+gap+sum(d[j]*d[sig[j]] for j in range(1,k+1))
    assert Q(y)==ideal+2*sum(i*b[j-1] for i,j in enumerate(pi,1))
    assert Q(y)<=n-B+2*r*trunc+p*r*r
    return badL,badH,y,tuple(inc[j] for j in range(1,k+1) if j not in H)
checks=0
for f,r in [(4,1),(5,2),(6,3),(8,2)]:
    k=f+2*r
    for F in combinations(range(1,k+1),f):
        V=tuple(x for x in range(1,k+1) if x not in F)
        seen=set()
        for M in matchings(V):
            for choice in range(4):
                inc=[0]+[(j*choice+choice*choice)%5 for j in range(1,k+1)]
                key=compression(k,r,f,F,M,inc)
                assert key not in seen
                seen.add(key)
                checks+=1
print('PASS: rank energy, gap compression and full side-information injection:',checks)
alloc=0
for rows,cols in [((2,2),(2,3)),((2,2,2),(2,3,3)),((1,2,2),(2,2,3))]:
    rr=[i for i,n in enumerate(rows) for _ in range(n)]
    cc=[j for j,n in enumerate(cols) for _ in range(n)]
    tables=Counter()
    for y in permutations(range(len(cc)),len(rr)):
        table=[0]*(len(rows)*len(cols))
        for a,b in zip(rr,y):table[a*len(cols)+cc[b]]+=1
        tables[tuple(table)]+=1
    for tab,v in tables.items():
        den=prod(map(factorial,tab))
        for j,m in enumerate(cols):
            den*=factorial(m-sum(tab[j::len(cols)]))
        assert v*den==prod(map(factorial,rows+cols))
        alloc+=1
print('PASS: row-injection allocation formula with vacancies:',alloc,'tables')
fill=0
for r in range(2,7):
    for f in (1,5,25):
        k=f+2*r
        base=k*(k+1)*(k+2)//6+f*(f*f-1)//6
        for y in permutations(range(1,r+3),r-1):
            pairs=[(i+1,r+f+a) for i,a in enumerate(y,1)]
            fixed=list(range(r+1,r+f+1))
            before=1+2*sum(a*b for a,b in pairs)+sum(a*a for a in fixed)
            diff=Q(y)+2*sum(a-(r-i) for i,a in enumerate(y,1))
            assert before==base-2*k+1+diff
            for parity in (0,1):
                n=10*k**3+parity
                F=fixed.copy();P=pairs.copy()
                if sum(F)%2!=parity:
                    F[0]=r;P[-1]=(r+1,P[-1][1])
                W=1+sum(a*a for a in F)+2*sum(a*b for a,b in P)
                assert (n-W+1)%2==0
                v=(n-W+1)//2
                assert v>max(max(b for _,b in P),max(F))
                assert W+2*v-1==n
                assert len(set(F+[v,1]+[j for p in P for j in p]))==k
                fill+=1
print('PASS: exact weight reconstruction with true support gaps:',fill,'cases')
