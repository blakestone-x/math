"""Exact finite checks for (3), conic uniqueness and the frame sums.
Only standard-library integer and rational arithmetic is used.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, product
from math import isqrt

def add(a,b): return a[0]+b[0],a[1]+b[1]
def sub(a,b): return a[0]-b[0],a[1]-b[1]
def mul(a,b): return a[0]*b[0]-a[1]*b[1],a[1]*b[0]+a[0]*b[1]
def conj(a): return (a[0],-a[1])
def norm(a): return a[0]*a[0]+a[1]*a[1]
def div(a,b):
    x,y=mul(a,conj(b)); t=norm(b)
    return F(x,t),F(y,t)
def dist(a,b): return norm(sub(a,b))
def act(g,z): return add(mul(g[0],z),g[1])
def back(g,z): return mul(conj(g[0]),sub(z,g[1]))
def turn(x,y,z): return mul(conj(sub(y,x)),sub(z,x))[1]
one=(1,0)
def weighted():
    # Exact discrete sum for all spans up to the support cutoff.
    cases=0
    for D in range(3,100):
        for u in range(1,D-1):
            T=F(4*D,u)
            # Expanded sum over s=2..k of (s-1)(T-s)^2.
            k=int(T)
            l1=F(k*(k+1),2)
            l2=F(k*(k+1)*(2*k+1),6)
            val=(l1-k)*T*T-2*T*(l2-l1)+l1*l1-l2
            assert 12*val<=T**4
            if u<=4:
                assert val==sum((s-1)*(T-s)**2 for s in range(2,k+1))
            cases+=1
    print("triangular profile norm tests:",cases)

def conics():
    def det5(M):
        A=[list(row) for row in M]
        r=0
        for c in range(len(A[0])):
            pivot=next((i for i in range(r,len(A)) if A[i][c]),None)
            if pivot is None: continue
            A[r],A[pivot]=A[pivot],A[r]
            for i in range(r+1,len(A)):
                a,b=A[r][c],A[i][c]
                A[i]=[a*x-b*y for x,y in zip(A[i],A[r])]
            r+=1
        return r
    cases=0
    for S in ([(t,t*t) for t in range(-6,7)],
              [(t,F(60,t)) for t in range(1,13)]):
        for X in combinations(S,5):
            assert det5([(1,x,y,x*x,x*y,y*y) for x,y in X])==5
            cases+=1
    # Direct formula for the rotation-part gate at trace zero and away.
    angles={div((j,k),(j,-k)) for j,k in product(range(-5,6),repeat=2) if j or k}
    hits=[]
    for a,b in ((1,-1),(1,2),(0,1)):
        count=0
        for x,y in angles:
            s=a*x*x+b*y*y; t=(a-b)*x*y; r=a*y*y+b*x*x
            if t==0 and s*b==r*a: count+=1
        hits.append(count)
    assert hits==[4,2,2]
    print("five-pin uniqueness, rotation counts:",cases,hits)

def check_classes(sets):
    # Exact congruent-vs-all profile energy and direct conjugate census.
    u,v,S=sets
    assert len(S)==u+2+v
    for x,y,z in combinations(S,3):
        assert turn(x,y,z)>0 and dist(x,z)>max(dist(x,y),dist(y,z))
    lengths=sorted({dist(x,y) for x,y in combinations(S,2)})
    rank={z:i for i,z in enumerate(lengths)}
    D=len(lengths)
    A=[S[i:i+3] for i in range(u)]; X=S[-v:]; Y=set(X)
    sig=lambda a:tuple(dist(x,y) for x,y in combinations(a,2))
    prof=lambda a,x:tuple(rank[dist(x,y)] for y in a)
    profiles=[{prof(a,x) for x in X} for a in A]
    allE=sum(len(U&V) for U,V in product(profiles,repeat=2))
    assert 16*D**3*allE>=3*u**4*v**2
    for x in X:
        spans=[p[0]-p[-1] for p in (prof(a,x) for a in A)]
        assert sum(spans)<=2*D
        assert 2*sum(max(0,4*D-u*t) for t in spans)>=4*D*u
    classes=defaultdict(list)
    for i,a in enumerate(A): classes[sig(a)].append(i)
    E=N2=diag=conjugates=0
    for J in classes.values():
        B=A[J[0]]
        frames={}
        for i in J:
            a=A[i]
            r=div(sub(B[1],B[0]),sub(a[1],a[0]))
            g=(r,sub(B[0],mul(r,a[0])))
            assert norm(r)==1 and [act(g,z) for z in a]==B
            frames[i]=g
        framesets={i:{act(g,z) for z in X} for i,g in frames.items()}
        for i,j in product(J,repeat=2):
            common=len(framesets[i]&framesets[j])
            assert common==len(profiles[i]&profiles[j])
            E+=common
        val=0
        for z,k in product(X,J):
            cnt=sum(act(frames[i],z) in framesets[k] for i in J)
            val+=cnt*cnt
            diag+=cnt
        N2+=val
        counts=Counter()
        direct=0
        for i,j in product(J,repeat=2):
            fi,fj=frames[i],frames[j]
            if i==j:
                direct+=sum(len(framesets[i]&framesets[k]) for k in J)
                continue
            R=mul(fi[0],conj(fj[0]))
            w=div(sub(fi[1],mul(R,fj[1])),sub(one,R))
            assert act(fi,back(fj,w))==w
            counts[w]+=1
            domains={}
            fibers=Counter()
            mass=0
            for k in J:
                fk=frames[k]
                center=back(fk,w)
                fibers[center]+=1
                Fk={x for x in X if add(mul(R,sub(x,center)),center) in Y}
                if center in domains: assert domains[center]==Fk
                domains[center]=Fk
                mass+=len(Fk)
                for z in X:
                    a,b=act(fi,z),act(fj,z)
                    if a in framesets[k] and b in framesets[k]:
                        assert back(fk,b) in Fk
                        direct+=1
                conjugates+=1
            assert all(len(A&B)<=2 for A,B in combinations(domains.values(),2))
            assert mass**2<=v*(max(fibers.values())*mass+2*len(J)**2)
        assert direct==val
        bins=[]
        for w,tot in counts.items():
            bucket=defaultdict(set)
            for i,g in frames.items(): bucket[back(g,w)].add(i)
            assert tot==sum(len(L)*(len(L)-1) for L in bucket.values())
            for y,L in bucket.items():
                a=next(a for a in B if a!=w)
                points={back(frames[i],a) for i in L}
                assert len(points)==len(L) and {dist(z,y) for z in points}=={dist(a,w)}
                bins.append(L)
        assert all(len(V&W)<=1 for V,W in combinations(bins,2))
    assert diag==E and N2*u*v>=E**2
    print("fixture u,v; classes; energy, congruent, second moment, conjugates:",
          u,v,sorted(map(len,classes.values())),allE,E,N2,conjugates)

def caps():
    # Rational arcs with translated subchains, then a parabolic chain.
    rot=div((64,1),(64,-1))
    for u,v,step in ((8,8,100),(10,7,4),(12,6,3)):
        z=one; S=[]
        for j in range(u+v+2):
            i=j//step
            S.append(add(z,(F(i,10**7),F(i*i,10**7))))
            z=mul(rot,z)
        check_classes((u,v,S))
    # Two nearby concentric radii exchanged between one anchor triple
    # and six pins: congruence fails while the profiles still agree.
    z=one; S=[]
    for j in range(18):
        r=1+F(int(j//3 in (1,2,4)),10**7)
        S.append(mul(z,(r,0)))
        z=mul(rot,z)
    assert dist(S[0],S[1])!=dist(S[3],S[4])
    assert all(dist(S[i],S[j])==dist(S[i+3],S[j+3]) for i in range(3) for j in (6,7,8,12,13,14))
    check_classes((4,12,S))
    check_classes((8,7,[(128*j,j*j) for j in range(17)]))

def large_class():
    # A full ordered arc in a sufficiently large regular polygon:
    # angle steps are integers without wrap. Every overlapping triple
    # has the same shape. Direct frames subtract the start index.
    u,v=151,109
    X=range(u+2,u+2+v)
    assert u*u>100*u   # center fiber genuinely large
    E=sum(max(0,v-abs(i-k)) for i,k in product(range(u),repeat=2))
    N2=sum(sum(z-i+k in X for i in range(u))**2 for z,k in product(X,range(u)))
    assert N2*u*v>=E**2
    # All h_i h_j^{-1} are nontrivial rotations about the same center
    # off the diagonal. Direct interval overlaps for each shift.
    bound=u*E
    assert N2<=bound
    assert E==sum(max(0,v-abs(d))*(u-abs(d)) for d in range(1-u,u))
    print("large single-center class u,v,energy,moment,upper:",u,v,E,N2,bound)

if __name__=='__main__':
    weighted()
    conics()
    caps()
    large_class()
