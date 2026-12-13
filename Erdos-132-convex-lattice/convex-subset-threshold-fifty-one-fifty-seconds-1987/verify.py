"""Exact finite checks, not proofs of the asymptotic conic and shell inputs."""
from itertools import permutations, product, combinations
from fractions import Fraction as F

def cauchy():
    # All lists of three partial permutations on three symbols.
    q=3
    maps=[dict(zip(A,B)) for t in range(q+1) for A in combinations(range(q),t)
          for B in permutations(range(q),t)]
    count=off=0
    for G in product(maps,repeat=q):
        U=[set(g) for g in G]
        weights=sum(map(len,U))
        total=sum(len(A & B) for A in U for B in U)
        diag=full=0
        for A in U:
            images=[{g[x] for x in A if x in g} for g in G]
            profile=[sum(y in B for B in images) for y in range(q)]
            assert sum(profile)==sum(len(A & B) for B in U)
            first=sum(k*k for k in profile)
            second=sum(len(A & B) for A in images for B in images)
            assert first==second
            diag+=sum(map(len,images))
            full+=second
        assert total==diag<=q**3
        assert q*total>=weights**2 and q*q*full>=total**2
        assert q**4*full>=weights**4
        count+=1
        off+=full-diag
    print('three-symbol partial-injection lists, off-diagonal witnesses:',count,off)

def mul(x,y):
    a,b=x; c,d=y
    return a*c-b*d,a*d+b*c
def add(x,y): return x[0]+y[0],x[1]+y[1]
def sub(x,y): return x[0]-y[0],x[1]-y[1]
def conj(x): return x[0],-x[1]
def scale(t,x): return t*x[0],t*x[1]
def norm(x): return x[0]*x[0]+x[1]*x[1]
def dis(x,y): return norm(sub(x,y))

def geometry(q,mode):
    # Gaussian integer powers of (u+i)/(u-i), with one common scaling.
    u=4096
    den=u*u+1
    R=den**(4*q)
    powers=[]
    z=(1,0)
    for j in range(4*q):
        powers.append(scale(den**(4*q-j),z))
        z=mul(z,(u*u-1,2*u))
    v=[(i*i,i) if mode==1 else (0,0) for i in range(q)]
    anchors=[add(powers[j],v[j//3]) for j in range(3*q)]
    X=[add(powers[3*q+j],v[j//3]) for j in range(q)]
    if mode==2:
        # Drop the triple congruences, preserving the strict chain.
        anchors=[add(a,(j*j,-j)) for j,a in enumerate(anchors)]
    S=anchors+X
    diffs=[sub(b,a) for a,b in zip(S,S[1:])]
    assert all(y>10*abs(x) for x,y in diffs)
    assert all(mul(conj(v),w)[1]>0 for v,w in zip(diffs,diffs[1:]))
    T=[anchors[3*i:3*i+3] for i in range(q)]
    lengths=sorted({dis(x,y) for x,y in combinations(S,2)})
    D=len(lengths)
    rank={z:i for i,z in enumerate(lengths)}
    def prof(t,x): return tuple(rank[dis(a,x)] for a in t)
    sets=[{prof(t,x) for x in X} for t in T]
    assert all(len(A)==q for A in sets)
    good=[]
    for x in X:
        row=[prof(t,x) for t in T]
        assert sum(z[0]-z[2] for z in row)<=D
        good.extend(z for z in row if q*(z[0]-z[2])<=2*D)
    assert 2*len(good)>=q*q
    assert len(set(good))*q*q<=4*D**3
    row_sums=[sum(len(a&b) for b in sets) for a in sets]
    assert max(row_sums)*16*D**3 >= q**5
    sig=[tuple(dis(x,y) for x,y in combinations(t,2)) for t in T]
    if mode==2:
        assert len(set(sig))==q
        print('noncongruent chain q, D, best profile weight:',q,D,max(row_sums))
        return
    assert len(set(sig))==1
    G=range(q)
    # i-th motion has rotation powers[3*i]/R and translation v[i].
    Grot=[powers[3*i] for i in G]
    def image(i,z): return add(mul(Grot[i],z),scale(R,v[i]))
    for i in G:
        assert [image(i,z) for z in T[0]]==[scale(R,z) for z in T[i]]
    SX={scale(R,z) for z in X}
    U=[{x for x in X if image(i,x) in SX} for i in G]
    assert all(len(U[i])==len(sets[0]&sets[i]) for i in G)
    sums=sum(map(len,U))
    W=0; heavy=light=0; maxfib=0
    X2={scale(R**2,z) for z in X}
    for i,j in product(G,repeat=2):
        if i==j:
            W+=sum(len(U[i]&U[h]) for h in G)
            continue
        # k=g_j^{-1}g_i. Denominator R^2 for its rotation and R for
        # its translation. The conjugates use denominator R^2 throughout.
        kr=mul(conj(Grot[j]),Grot[i])
        kt=mul(conj(Grot[j]),sub(v[i],v[j]))
        assert kr!=(R**2,0)
        conjugates={}
        fibers={}
        for h in G:
            B=add(mul(Grot[h],kt),mul(sub((R**2,0),kr),v[h]))
            if B not in conjugates:
                conjugates[B]={z for z in X if add(mul(kr,z),B) in X2}
            fibers.setdefault(B,[]).append(h)
            A={image(i,x):x for x in U[h] if x in U[i]}
            L={image(j,x):x for x in U[h] if x in U[j]}
            common=set(A)&set(L)
            W+=len(common)
            for y in common:
                hx=image(h,A[y])
                hxprime=image(h,L[y])
                assert hx in SX and hxprime in SX
                assert add(mul(kr,hx),scale(R,B))==scale(R**2,hxprime)
            assert len(common)<=len(conjugates[B])
        assert all(len(a&b)<=1 for a,b in combinations(conjugates.values(),2))
        mass=sum(len(a) for a in conjugates.values() if len(a)**2>=4*q)
        assert 3*mass<=4*q
        for B,Ue in conjugates.items():
            if len(Ue)**2>=4*q: heavy+=1
            else: light+=1
            maxfib=max(maxfib,len(fibers[B]))
            # Center B/(R^2-kr). All target first anchors have same
            # radius around it; if it is the first anchor, switch to second.
            for a in (0,1):
                radii={norm(sub(mul(sub((R**2,0),kr),T[h][a]),B)) for h in fibers[B]}
                assert len(radii)==1
                if 0 not in radii: break
            else: raise AssertionError('center hit two anchors')
    assert W*q**4>=sums**4
    print('chain mode, q, D, matches, second moment, heavy/light, max fiber:',
          mode,q,D,sums,W,heavy,light,maxfib)

def exponents():
    for a in (F(0), F(1,1000), F(1,52)):
        m=F(51,52)+a
        assert 4*m-3==F(12,13)+4*a
        assert 13*m-12==F(3,4)+13*a
        assert 4*m-3>F(3,4)+6*a
        assert 4*(4*m-3)/3>1
        if a: assert 0<6*a<F(1,4) and 13*m-12>F(3,4)+6*a
    print('exponent identities: exact')

if __name__=='__main__':
    cauchy()
    for q in (8,13):
        for mode in range(3): geometry(q,mode)
    exponents()
