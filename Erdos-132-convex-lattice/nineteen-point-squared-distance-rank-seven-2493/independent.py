"""Check 2493 by unlabeled tree growth and congruence compression.
No imports beyond Python standard library.  Run with assertions enabled.
"""
from collections import Counter
from itertools import combinations
from math import isqrt

def key(t):
    def root(i,p):
        return '('+''.join(sorted(root(j,i) for j in t[i] if j!=p))+')'
    return min(root(i,-1) for i in range(len(t)))

trees={0:[()]}
bank=[]
for m in range(1,12):
    new={}
    for t in trees.values():
        for i in range(m):
            s=t[:i]+[t[i]+(m,)]+t[i+1:]+[(i,)]
            new[key(s)]=s
    trees=new
    for s in trees.values():
        if all(sum(len(s[j])>=2 for j in row)<=2 for row in s):
            bank.append(s)
print('caterpillar counts',sorted(Counter(len(t)-1 for t in bank).items()))

def forests(lim=len(bank)-1,m=0,a=0):
    if m:
        yield [],m,a
    for i in range(lim,-1,-1):
        s=len(bank[i])
        if m+s-1<=11 and a+s<=19:
            for t,m1,a1 in forests(i,m+s-1,a+s):
                yield [bank[i]]+t,m1,a1

P=2**127-1
x=4
for _ in range(125):
    x=(x*x-2)%P
assert x==0 and 18*(12**2*18)**9 < P

def spans(M,d):
    # Rows of the evaluation map on E.  Enumerate every possible
    # row hyperplane (d=2,3), respectively codimension 2 (d=4).
    R=list(zip(*M))
    k=1 if d==2 else 2
    for rows in combinations(R,k):
        A=[]
        for r in rows:
            r=list(r)
            for j,w in A:
                r=[(x-r[j]*y)%P for x,y in zip(r,w)]
            i=next((i for i,x in enumerate(r) if x%P),None)
            if i is None:
                break
            w=pow(r[i],-1,P)
            A.append((i,[(w*x)%P for x in r]))
        if len(A)<k:
            continue
        supp=[]
        for i,row in enumerate(R):
            for j,w in A:
                row=[(x-row[j]*y)%P for x,y in zip(row,w)]
            if any(row):
                supp.append(i)
        yield supp

def null(t,F):
    # Use e_i-e_18 on sum zero. All minors < (12 sqrt(18))^18 < P.
    A=[[0]*19 for _ in range(19)]
    b=0
    for tree in F:
        for i,N in enumerate(tree):
            for j in N:
                A[i+b][j+b]=1
        b+=len(tree)
    for i in range(19):
        A[i][i]=-t
    B=[[A[i][j]-A[i][-1]-A[-1][j]+A[-1][-1] for j in range(18)] for i in range(18)]
    piv=[]
    for j in range(18):
        n=len(piv)
        h=next((i for i in range(n,18) if B[i][j]),None)
        if h is None:
            continue
        piv.append(j)
        B[h],B[n]=B[n],B[h]
        z=pow(B[n][j],-1,P)
        B[n]=[(z*x)%P for x in B[n]]
        for i in range(18):
            if i!=n and B[i][j]:
                y=B[i][j]
                B[i]=[(x-y*z)%P for x,z in zip(B[i],B[n])]
    out=[]
    if 14<=len(piv)<=16:
        for j in range(18):
            if j in piv:
                continue
            v=[0]*18
            v[j]=1
            for k,p in enumerate(piv):
                v[p]=-B[k][j]
            v.append(-sum(v))
            out.append([x%P for x in v])
    return 18-len(piv),out

def star(t):
    return len(t)==6 and sorted(map(len,t))==[1,1,1,1,3,3]
Fcounts=Counter()
dims=Counter()
terminal=Counter()
todo=[]
for F,m,a in forests():
    assert a==sum(map(len,F))
    Fcounts[m]+=1
    for t in range(-isqrt(m),isqrt(m)+1):
        d,S=null(t,F)
        dims[d]+=1
        if not S:
            continue
        k=1+(d==4)
        if t==0 and 19-a>=k+1:
            terminal['isolate']+=1
        elif any(len(U)<=5 for U in spans(S,d)):
            terminal['small']+=1
        elif d==4 and sum(any(x) for x in zip(*S))<=15 and any(len(U)<=6 and max(U)<a for U in spans(S,d)):
            terminal['four']+=1
        elif d==2 and sum(star(x) for x in F)==2 and all(star(x) or len(x)==2 for x in F) and t in (-2,1):
            terminal['double']+=1
        else:
            todo.append((t,d,S,F))
print('forest counts',sorted(Fcounts.items()),sum(Fcounts.values()))
print('compressed nullities',sorted(dims.items()),sum(dims.values()))
print('terminal checks',sorted(terminal.items()))
print('unresolved',len(todo))
if todo:
    print(todo[:3])
assert not todo
