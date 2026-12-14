"""Independent exact geometric probes for the virtual-source and arc tests."""
from itertools import combinations, product
from fractions import Fraction as F

def d(a,b): return (a[0]-b[0])**2+(a[1]-b[1])**2
def turn(a,b,c):
    return (b[0]-a[0])*(c[1]-a[1])-(c[0]-a[0])*(b[1]-a[1])
def hull(X):
    def part(Y):
        ans=[]
        for v in Y:
            while len(ans)>=2 and turn(ans[-2],ans[-1],v)<=0: ans.pop()
            ans.append(v)
        return ans[:-1]
    return part(X)+part(reversed(X))
def target(A,B,P,X):
    # Clip [0,1] on the entire source segment by all farthest inequalities.
    lo,hi=0,1
    for Q in X:
        a=d(A,P)-d(A,Q)
        b=d(B,P)-d(B,Q)
        if a<0 and b<0: return False
        if a<0: lo=max(lo,F(-a,b-a))
        if b<0: hi=min(hi,F(a,a-b))
        if lo>hi: return False
    return True

grid=tuple(product(range(4),range(3)))
sets=diams=virt=ties=0
def allsets():
    for mask in range(1<<len(grid)):
        yield [v for i,v in enumerate(grid) if mask>>i&1]
    for s in (-1,1):
        yield sorted([(0,0),(65,0),(63,16*s),(60,25*s),(56,33*s),(52,39*s)])
for X in allsets():
    if len(X)<3: continue
    H=hull(X)
    if len(H)<3: continue
    sets+=1
    E=tuple(zip(H,H[1:]+H[:1]))
    T={p for p in X if any(target(a,b,p,X) for a,b in E)}
    actual={p for p in X if any(d(z,p)==max(d(z,q) for q in X) for z in X)}
    assert actual<=T<=set(H)
    virt+=len(T-actual)
    L={d(p,q) for p,q in combinations(X,2)}
    K=len(L); diam=max(L)
    slack=2*K+2-len(T)
    assert slack>=0
    for p in T:
        assert sum(d(p,q)==diam for q in T)<=slack+1
    for a,b in combinations(X,2):
        if d(a,b)!=diam: continue
        diams+=1
        assert {a,b}<=T
        for sg in (-1,1):
            B=[x for x in T if sg*turn(a,b,x)>0]
            B.sort(key=lambda x:d(x,a)-d(x,b))
            assert len(B)<=K
            for p in B:
                assert any(sg*turn(a,b,u)<=0 and sg*turn(a,b,v)<=0 and target(u,v,p,X)
                           for u,v in E)
            for u,v in combinations(B,2): assert d(u,v)<min(d(u,b),d(a,v))
            for u,v,w in combinations(B,3): assert d(u,w)>max(d(u,v),d(v,w))
            for orig,seq in [(a,B),(b,B[::-1])]:
                for u,v in zip(seq,seq[1:]):
                    assert d(orig,u)<d(orig,v) or d(orig,u)==d(orig,v)==diam
                    ties+=int(d(orig,u)==d(orig,v))
assert ties>0 and virt>0
print("grid + fan sets / diameters / virtual-only targets / endpoint ties",sets,diams,virt,ties)

def circ(i,j): return (F(j*j-i*i,i*i+j*j),F(2*i*j,i*i+j*j))
U=(1,0); to=(0,0)
L=sorted({circ(i,j) for i in range(1,10) for j in range(1,6)},reverse=True)
probes=major=rev=0
for s in (-1,1):
    for V0 in L:
        V=(V0[0],s*V0[1]); D=d(U,V)
        # Orient the chosen arc counterclockwise from U; s<0 is major.
        Q=[q for q in L if q!=V and d(U,q)<=D and d(V,q)<=D]
        if len(Q)<3: continue
        for i,j in product(range(-4,5),repeat=2):
            W=(1+F(i,5),F(j,5))
            r=d(U,W)
            if not 0<r<1 or d(V,W)>D: continue
            if any(d(W,q)>D or W==q for q in Q): continue
            good=[u for u,q in enumerate(Q) if q[1]**2>=r]
            if not good: continue
            assert good==list(range(min(good),max(good)+1))
            assert all(d(W,Q[i])<d(W,Q[i+1]) for i in good[:-1])
            assert all(d(q,to)==1 for q in Q)
            probes+=1
            major+=int(s<0)
            rev+=int(j<0)
assert major>0 and rev>0 and probes>major
print("rational arc probes / major / negative tilts",probes,major,rev)
