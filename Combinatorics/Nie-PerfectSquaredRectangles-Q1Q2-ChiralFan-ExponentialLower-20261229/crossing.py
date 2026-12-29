from check import *
# exact affine forms (constant, coefficient Z, coefficient rZ)
def add(v,w):return tuple(a+b for a,b in zip(v,w))
def sub(v,w):return tuple(a-b for a,b in zip(v,w))
def mul(c,v):return tuple(c*a for a in v)
def aff(rows, hs):
    return [tuple(sum(a*h[j] for a,h in zip(row,hs)) for j in range(3)) for row in rows]
def insert(faces,abc,x):
    a,b,c=abc
    f=next(t for t in faces if set(t)==set(abc));faces.remove(f)
    a,b,c=f;faces.extend([(a,b,x),(b,c,x),(c,a,x)])
def fill(faces,abc,triples,start):
    mp={0:abc[0],1:abc[1],2:abc[2]}
    for i,t in enumerate(triples,3):
        x=start+i-3;insert(faces,tuple(mp[a] for a in t),x);mp[i]=x
    return mp
def rotation(faces,removed):
    succ={}
    for a,b,c in faces:
        for v,x,y in ((a,b,c),(b,c,a),(c,a,b)):
            assert (v,x) not in succ
            succ[v,x]=y
    rot={}
    for v,x in succ:
        if v in rot:continue
        cyc=[x];y=succ[v,x]
        while y!=x:cyc.append(y);y=succ[v,y]
        assert len(cyc)==len({b for a,b in succ if a==v})
        rot[v]=[y for y in cyc if frozenset((v,y)) not in removed]
    return rot
def allfaces(rot):
    seen=set();out=[]
    for a in rot:
        for b in rot[a]:
            if (a,b) in seen:continue
            cur=(a,b);cyc=[]
            while cur not in seen:
                seen.add(cur);x,y=cur;cyc.append(x)
                p=rot[y].index(x);cur=(y,rot[y][(p-1)%len(rot[y])])
            assert cur==(a,b)
            out.append(cyc)
    return out
def nonzero_z(f,lo,hi):
    a,b,c=f;assert c==0
    return (a+b*lo)*(a+b*hi)>0
def nonzero_zr(f,zmax):
    a,b,c=f;x=b+c*F(20,51);y=b+c*F(21,53)
    if a==0:return x*y>0
    return (a+x*zmax)*a>0 and (a+y*zmax)*a>0
def sums(v,rot,h,check):
    arr=[sub(h[w],h[v]) for w in rot[v]]
    for i in range(len(arr)):
        v0=(F(0),F(0),F(0))
        for k in range(1,len(arr)):
            v0=add(v0,arr[(i+k-1)%len(arr)])
            if not check(v0): return (v,rot[v],i,k,v0)
    return None
for baseidx,(tr,rem) in enumerate(bases):
    n,E=patch(tr,rem);H,R,V=harmonic(n,E);U,W=-R[0][2],-R[1][2]
    zl=(W-U)/(2*(3+U+W-rlo));zh=(W-U)/(2*(3+U+W-rhi))
    for bit,T in enumerate([A,B]):
        faces=[(0,1,2),(0,2,1)]
        # fill base uses specific oriented side, because initial two same vertex sets, insert finds first
        fill(faces,(0,1,2),tr,3)
        Wnodes=[2]+list(range(n,n+24))
        for i in range(1,len(Wnodes)):
            insert(faces,(0,1,Wnodes[i-1]),Wnodes[i])
        m1=fill(faces,(0,Wnodes[19],Wnodes[20]),tree_to_triples(T),n+24)
        m2=fill(faces,(1,Wnodes[19],Wnodes[20]),tree_to_triples(A),n+31)
        rot=rotation(faces,{frozenset(e) for e in rem})
        hbase={i:v for i,v in enumerate(aff(H,[(F(0),0,0),(F(1),0,0),(F(1,2),F(1),0)]))}
        hbase[Wnodes[1]]=(F(1,2)-(W-U)/2,3+U+W,0)
        err=[]
        for i in range(2,n):
            e=sums(i,rot,hbase,lambda f:nonzero_z(f,zl,zh))
            if e:err.append(e)
        for f in allfaces(rot):
            if all(i<n for i in f):
                for a,b in combinations(f,2):
                    if not nonzero_z(sub(hbase[a],hbase[b]),zl,zh):err.append(('face',f,a,b))
        hd={0:(F(0),0,0),1:(F(1),0,0),Wnodes[19]:(F(1,2),F(1),0),Wnodes[20]:(F(1,2),0,F(1)),Wnodes[18]:(F(1,2),F(92,11),F(-35,11)),Wnodes[21]:(F(1,2),F(-35,11),F(92,11))}
        for mp,HH in [(m1,H1 if bit==0 else H2),(m2,H1)]:
            q=aff(HH,[hd[mp[i]] for i in range(3)])
            for i in range(3,len(q)):hd[mp[i]]=q[i]
        for v in [Wnodes[19],Wnodes[20]]+list(range(n+24,n+38)):
            e=sums(v,rot,hd,lambda f:nonzero_zr(f,zh/2**19))
            if e:err.append(e)
        assert not err,(baseidx,bit,err)
        print('base',baseidx,'bit',bit,'noncrossing PASS')

