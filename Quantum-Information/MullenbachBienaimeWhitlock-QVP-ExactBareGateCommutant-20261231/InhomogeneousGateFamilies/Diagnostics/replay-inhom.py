"""Exact modular rank and independent gap-count checks for inhomogeneous gate families."""
from collections import defaultdict
from itertools import combinations_with_replacement
import random
# import original definitions without running homogeneous diagnostic
from pathlib import Path
src=Path(__file__).with_name('replay.py').read_text().split('for unit in (True,False):')[0]
exec(src)
inv5=pow(5,-1,p); inv13=pow(13,-1,p)
V=[[3*inv5%p,4*inv5%p],[4*inv5%p,-3*inv5%p]]
W=[[5*inv13%p,12*inv13%p],[12*inv13%p,-5*inv13%p]]
def phase(A,z):return [[z*x%p for x in row] for row in A]
families={'u':[V], 'v':[W], 'm':[phase(V,imag)], 'f':[V,W],
          'scalar':[V,[[imag,0],[0,imag]]], 'same':[V,phase(V,-1)]}
e=lambda spec: int(spec in ('u','v'))
# type m,scalar,same commuting no-unit tuples: two characters; f full M2
def actual_blocks(L, ss, specs):
    ix={x:i for i,x in enumerate(ss)}
    allg=[]
    def bit(s,i):return (s>>(i-1))&1 if 1<=i<=L else 0
    for i in range(2,L+1):
        for w in families[specs[i]]:
            rows=[]
            for x in ss:
                j=ix[x]; v=bit(x,i)
                if bit(x,i-1)==1 and bit(x,i+1)==0:
                    rows.append([(j,w[v][v]),(ix[x^(1<<(i-1))],w[v][1-v])])
                else:rows.append([(j,1)])
            allg.append(rows)
    # L=1 no gates, add identity for convenient dimension bookkeeping
    return allg or [[[(j,1)] for j in range(len(ss))]]

def predicted(L,specs):
    out=defaultdict(int)
    for ss in sectors(L):
        s=ss[0]; bit=lambda i:(s>>(i-1))&1 if 1<=i<=L else 0
        walls=[i for i in range(L+1) if not bit(i) and bit(i+1)]
        ints=[(a+2,b-1) for a,b in zip(walls,walls[1:]+[L+1]) if a+2<=b-1]
        labels=[()]
        for a,b in ints:
            l=b-a+1
            if all(e(specs[i]) for i in range(a,b+1)):opts=[(),((a,b,0),)]
            elif l==1 and specs[a]!='f': opts=[((a,b,1),),((a,b,2),)]
            else:opts=[((a,b,0),)]
            labels=[x+y for x in labels for y in opts]
        for sig in labels: out[sig]+=1
    P=[1,1]
    for j in range(2,L+2): P.append(1+P[j-2]+e(specs.get(j-1,'m'))*(P[j-1]-1))
    assert P[-1]==out[()]
    # independent relative gap recurrence
    def Q(u,v):
        n=v-u+1
        if n<=0:return 1
        z=[1,0]
        for j in range(2,n+1):z.append(z[j-2]+e(specs.get(u+j-1,'m'))*z[j-1])
        return z[-1]
    for A,m in out.items():
        if not A:continue
        mul=P[A[0][0]-2]
        for (a,b,_),(c,d,_) in zip(A,A[1:]):mul*=Q(b+1,c-3)
        mul*=Q(A[-1][1]+1,L)
        assert mul==m,(A,m,mul)
    return sum(m*m for m in out.values()),P[-1]

random.seed(156)
for L in range(2,8):
    for k in range(4):
        specs={i:random.choice(tuple(families)) for i in range(2,L+1)}
        ss=sectors(L); G=[actual_blocks(L,s,specs) for s in ss]
        rankdim=sum(nullity(G[i],G[j])*(1 if i==j else 2) for i,j in combinations_with_replacement(range(len(ss)),2))
        expected,fixed=predicted(L,specs)
        print(f'L={L} specs={list(specs.values())} modular={rankdim} predicted={expected} fixed={fixed}',flush=True)
        assert rankdim==expected
print("all 24 inhomogeneous modular tests agree")
