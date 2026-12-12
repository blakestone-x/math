from sympy import QQ,sqrt
from itertools import combinations,product
from collections import Counter
K=QQ.algebraic_field(sqrt(3));z,o,t=K.zero,K.one,K.unit
def rot(v):a,b=v;return ((t*a-t*b)/2,(t*a/3+t*b)/2)
V=[(o,z)]
for _ in range(11):V.append(rot(V[-1]))
assert rot(V[-1])==V[0] and len(set(V))==12
def norm(v):x,y=v;return x*x+3*y*y
def diff(a,b):return a[0]-b[0],a[1]-b[1]
def d(a,b):return norm(diff(a,b))
D={d(V[0],x)for x in V[1:]};assert len(D)==6 and o in D
tri=list(product(D,repeat=3))
omissions={min(tuple(sorted((r+s*x)%12 for x in y))for r in range(12)for s in (-1,1))for y in combinations(range(12),2)}
for L in sorted(omissions):
    W=[v for i,v in enumerate(V)if i not in L]
    assert {d(a,b)for a,b in combinations(W,2)}==D
    C={(z,z)};trials=0
    for a,b,c in combinations(W[:7],3):
        h,j=diff(b,a); k,l=diff(c,a); h,j,k,l=2*h,6*j,2*k,6*l
        de=h*l-j*k;assert de
        h,j,k,l=h/de,j/de,k/de,l/de
        yy=norm(b)-norm(a);zz=norm(c)-norm(a)
        for t,u,v in tri:
            r=yy+t-u;s=zz+t-v
            q=(r*l-j*s,h*s-r*k);trials+=1
            if d(q,a)==t:C.add(q)
    W0=set(W);Q=[];N=[]
    for q in C-W0:
        new={d(q,w)for w in W}-D
        if len(new)<=2:Q.append(q);N.append(new)
    pair=[[d(a,b)for b in Q]for a in Q]
    for r,row in enumerate(pair):assert all(x or j==r for j,x in enumerate(row))
    count=0;best=0
    def dfs(keep,opts,pal):
        global count,best
        count+=1;best=max(best,len(keep))
        while opts and len(opts)+len(keep)>best:
            i=opts.pop();s=pal|N[i]|({pair[i][j]for j in keep}-D)
            if len(s)<=2:dfs(keep+[i],opts.copy(),s)
    dfs([],list(range(len(Q))),set())
    print('omitted',L,'trials',trials,'solved',len(C),'singletons',len(Q),'maxadd',best,flush=True)
