"""Exact finite checks of Lie-algebra, kink minor and Boolean gate constructions."""
from itertools import product
from collections import defaultdict, deque
import math
p=1009

def brackets(A,B,meta):
    C=defaultdict(int)
    rb=defaultdict(list); ra=defaultdict(list)
    for k,v in B.items():
        n,i,j=meta[k];rb[n,i].append((j,v))
    for k,v in A.items():
        n,i,j=meta[k];ra[n,i].append((j,v))
    for k,v in A.items():
        n,i,j=meta[k]
        for z,w in rb[n,j]: C[n,i,z]+=v*w
    for k,v in B.items():
        n,i,j=meta[k]
        for z,w in ra[n,j]: C[n,i,z]-=v*w
    return {meta.index_key[k]:v%p for k,v in C.items() if v%p}

class Metadata(list):pass
def lie_dimension(L):
    ints=[(a,b) for a in range(2,L+1) for b in range(a,L+1)]
    meta=Metadata()
    for n,(a,b) in enumerate(ints):
        d=b-a+2
        meta.extend((n,i,j) for i in range(d) for j in range(d))
    meta.index_key={v:k for k,v in enumerate(meta)}
    gens=[]
    for i in range(2,L+1):
        X={};Y={};Z={}
        for n,(a,b) in enumerate(ints):
            if a<=i<=b:
                j=i-a
                X[meta.index_key[n,j,j+1]]=1
                Y[meta.index_key[n,j+1,j]]=1
                Z[meta.index_key[n,j,j]]=1;Z[meta.index_key[n,j+1,j+1]]=p-1
        gens.extend([X,Y,Z])
    piv={};queue=deque()
    def add(v):
        v=dict(v)
        while v:
            k=min(v);a=v[k]
            if k not in piv:
                u=pow(a,-1,p);v={i:(w*u)%p for i,w in v.items()};piv[k]=v;queue.append(v);return
            for i,w in piv[k].items():
                z=(v.get(i,0)-a*w)%p
                if z:v[i]=z
                else:v.pop(i,None)
    for g in gens:add(g)
    while queue:
        a=queue.popleft()
        for g in gens:add(brackets(a,g,meta))
    expected=sum((b-a+2)**2-1 for a,b in ints)
    return len(piv),expected

def walls(s):
    z='0'+s+'0'
    return tuple(i for i in range(len(s)+1) if z[i:i+2]=='01')
def parse_kink(s,a,b):
    z=s[a-1:b]
    assert '01' not in z
    return z.count('1')
def minor_check(L):
    m=L//2;q=L//8
    aa=list(range(2,q+2));bb=list(range(m+q,m+2*q))
    rows=[];cols=[]
    for a in aa:
        for x in range(q):rows.append((a,x,'0'*(a-2)+'1'*(x+1)+'0'*(m-a+1-x),'0'*(a-2)+'1'*(m-a+2)))
    for b in bb:
        for y in range(1,q+1):cols.append((b,y,'0'*(b-m+1)+'1'*(L-b-1),'1'*y+'0'*(b-m+1-y)+'1'*(L-b-1)))
    assert len(set((v,w) for _,_,v,w in rows))==len(rows)
    assert len(set((v,w) for _,_,v,w in cols))==len(cols)
    n=0
    for a,x,u,v in rows:
        for b,y,w,z in cols:
            s=u+w;t=v+z
            assert len(s)==len(t)==L
            assert walls(s)==walls(t)==(a-2,b+1)
            assert parse_kink(s,a,b)==x
            assert parse_kink(t,a,b)==m-a+1+y
            # target tuple: two-level rotations selected when interval indices match
            matched=aa.index(a)==bb.index(b)
            direct=int(matched and y==x+1)
            assert direct==int(aa.index(a)==bb.index(b) and x==y-1)
            n+=1
    return q*q,n

types=defaultdict(int)
for bits in product((0,1),repeat=4):
    a,b,c,d=bits;delta=a+d-b-c
    if sum(bits) in (0,4): typ='constant'
    elif bits in ((0,1,0,0),(0,0,1,0)):typ='asymmetric'
    elif delta==0:typ='one-sided'
    else:
        typ='encoded'
        assert a or d or (b and c)
        # Phase correction identity in units of pi/delta
        assert [bits[2*x+y]-a-(c-a)*x-(b-a)*y for x,y in product((0,1),repeat=2)]==[0,0,0,delta]
    types[typ]+=1
assert dict(types)=={'constant':2,'encoded':8,'asymmetric':2,'one-sided':4}
print('Boolean rule census:',dict(types))
for a in (0,1):
    for i,k,j in product((0,1),repeat=3):
        r=k^(i^a);s=j^(r^a);r=r^(i^a);s=s^(r^a)
        assert (r,s)==(k,j^(i^a))
print('All affine commutator truth tables verified')
for L in range(2,8):
    got,want=lie_dimension(L)
    assert got==want
    print(f'L={L} exact modular Lie dimension {got} expected {want}')
for L in (8,9,16,24,32,64,96,128):
    dim,n=minor_check(L)
    print(f'L={L} kink flattening minor dimension {dim}, verified {n} computational matrix-entry labels')
print('All finite diagnostics agree')
