from itertools import product, combinations
from collections import defaultdict
from random import Random

R=Random(15755)
def dot(a,b): return sum(x*y for x,y in zip(a,b))
def degrees(n,es,x):
    z=[0]*n
    for (u,v),a in zip(es,x):
        z[u]+=a;z[v]+=a
    return tuple(z)
def decomp(diff,kernel):
    rem=tuple(diff)
    while any(rem):
        s=[1 if x>=0 else -1 for x in rem]
        candidates=[]
        for a in product(*(range(abs(x)+1) for x in rem)):
            if not any(a):continue
            h=tuple(p*q for p,q in zip(s,a))
            if kernel(h):candidates.append(h)
        h=min(candidates,key=lambda z:sum(map(abs,z)))
        yield h
        rem=tuple(a-b for a,b in zip(rem,h))

base_checks=label_checks=gap_checks=0
for case in range(105):
    n=R.randrange(2,6);m=R.randrange(1,7)
    es=[tuple(R.sample(range(n),2)) for _ in range(m)]
    U=[R.randrange(1,3) for _ in es]
    labels=[[R.randrange(-1,2) for _ in es] for _ in range(2)]
    cost=[R.choice([-11,-3,0,1,10,10**20+3]) for _ in es]
    groups=defaultdict(list);basegroups=defaultdict(list)
    for x in product(*(range(u+1) for u in U)):
        b=degrees(n,es,x);l=tuple(dot(a,x) for a in labels)
        groups[b,l].append(x);basegroups[b].append(x)
    for xs in basegroups.values():
        z=xs[0]
        for y in xs[1:]:
            df=tuple(a-b for a,b in zip(y,z))
            for h in decomp(df,lambda x:not any(degrees(n,es,x))):
                assert sum(map(abs,h))<=2*n
                base_checks+=1
    for (b,l),xs in groups.items():
        z=min(xs,key=lambda x:dot(cost,x))
        for y in xs:
            ds=tuple(a-b for a,b in zip(y,z))
            hs=list(decomp(ds,lambda h:not any(degrees(n,es,h)) and all(dot(a,h)==0 for a in labels)))
            assert tuple(sum(h[i] for h in hs) for i in range(m))==ds
            assert all(dot(cost,h)>=0 for h in hs)
            label_checks+=len(hs)
            yp=tuple(z[i]+sum(h[i] for h in hs if dot(cost,h)>0) for i in range(m))
            assert all(0<=v<=u for v,u in zip(yp,U))
            assert degrees(n,es,yp)==b and tuple(dot(a,yp) for a in labels)==l
            assert dot(cost,yp)==dot(cost,y)
            assert sum(dot(cost,h)>0 for h in hs)<=dot(cost,y)-dot(cost,z)
            gap_checks+=1

def normalize(columns,U,w,x,n):
    # columns contain individual signed incidences, allowing repeated vertex;
    # zero after cancellation treated as free variable.
    rhs=[0]*n
    for col,a in zip(columns,x):
        for v,s in col:rhs[v]+=s*a
    b=rhs[:];es=[];ys=[];cs=[];caps=[];off=0;single=[]
    def new(d):
        b.append(d);return len(b)-1
    def add(u,v,a,cap,c=0):
        es.append((u,v));ys.append(a);caps.append(cap);cs.append(c)
    def loop(v,a,U,c=0):
        p=new(U);q=new(U)
        add(v,p,a,U,c);add(v,q,a,U);add(p,q,U-a,U)
    for col,cap,c,v in zip(columns,U,w,x):
        if len(col)==2 and col[0][0]==col[1][0] and col[0][1]!=col[1][1]:col=[]
        if not col:
            a=new(cap);z=new(cap);add(a,z,v,cap,c);add(a,z,cap-v,cap);continue
        if all(s==-1 for _,s in col):
            for a,_ in col:b[a]+=cap
            off+=c*cap;c=-c;v=cap-v;col=[(a,1) for a,_ in col]
        if len(col)==1:
            single.append((col[0][0],v,cap,c));continue
        if col[0][1]==col[1][1]==1:
            a=col[0][0];z=col[1][0]
            if a==z:loop(a,v,cap,c)
            else:add(a,z,v,cap,c)
        else:
            a=next(a for a,s in col if s==1);z=next(a for a,s in col if s==-1)
            b[z]+=cap;p=new(cap)
            add(a,p,v,cap,c);add(z,p,cap-v,cap)
    if single:
        B=sum(cap for _,_,cap,_ in single)
        if (B-sum(b))%2:B+=1
        D=new(B)
        for v,a,U,c in single:add(v,D,a,U,c)
        h=(B-sum(a for _,a,_,_ in single))//2
        loop(D,h,B//2)
    assert all(0<=a<=u for a,u in zip(ys,caps))
    assert degrees(len(b),es,ys)==tuple(b)
    assert off+dot(cs,ys)==dot(w,x)
    return True

normalize_checks=0
for _ in range(100):
    n=R.randrange(1,5);m=R.randrange(1,6)
    cols=[[(R.randrange(n),R.choice([-1,1])) for j in range(R.randrange(3))] for _ in range(m)]
    U=[R.randrange(1,3) for _ in cols];w=[R.randrange(-7,8) for _ in cols]
    for x in product(*(range(u+1) for u in U)):
        assert normalize(cols,U,w,x,n);normalize_checks+=1

# Actual private-pair matching gadget: exact set of decoded unit choices.
def matchings(adj,mask):
    if not mask:
        yield ();return
    low=mask&-mask;v=low.bit_length()-1
    rest=mask^low
    for u in adj[v]:
        if rest>>u&1:
            for M in matchings(adj,rest^(1<<u)):yield ((v,u),)+M

gadget_checks=0
for _ in range(60):
    n=R.randrange(2,5);m=R.randrange(1,4)
    es=[tuple(R.sample(range(n),2)) for _ in range(m)]
    U=[R.randrange(1,3) for _ in es]
    x0=[R.randrange(u+1) for u in U];b=degrees(n,es,x0)
    clones=[];N=0
    for bv in b:clones.append(list(range(N,N+bv)));N+=bv
    adj=[[] for _ in range(N+2*sum(U))]
    def add(a,b):adj[a].append(b);adj[b].append(a)
    units=[]
    for i,((u,v),cap) in enumerate(zip(es,U)):
        for k in range(cap):
            p,q=N,N+1;N+=2
            add(p,q)
            for a in clones[u]:add(a,p)
            for a in clones[v]:add(a,q)
            units.append((i,p,q))
    vals=set()
    for M in matchings(adj,(1<<N)-1):
        mate={a:b for a,b in M};mate.update({b:a for a,b in M})
        x=[0]*m
        for i,p,q in units:
            if mate[p]!=q:x[i]+=1
        assert degrees(n,es,x)==b
        vals.add(tuple(x))
    expected={x for x in product(*(range(u+1) for u in U)) if degrees(n,es,x)==b}
    assert vals==expected
    gadget_checks+=1
print('base primitive alternating move checks:',base_checks)
print('augmented conformal move checks:',label_checks)
print('exact gap witness checks:',gap_checks)
print('signed-incidence normalization checks:',normalize_checks)
print('exact matching gadget sets:',gadget_checks)
print('ALL CHECKS PASS')
