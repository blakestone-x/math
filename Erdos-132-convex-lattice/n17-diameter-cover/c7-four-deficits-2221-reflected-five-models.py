#!/usr/bin/env python3
"""Five exact reflected C7 residual parameter models."""

def check_d_ab():
    #!/usr/bin/env python3
    """Exact D-short/AD-long reflected C7 shard, C=r+1/2."""
    import sympy as sp
    from sympy.polys.rings import ring
    from sympy.polys.domains import QQ
    from functools import lru_cache
    from itertools import combinations,product
    from collections import Counter


    R,r=ring('r',QQ)
    half=R(sp.Rational(1,2))
    A=1-r*r; B=4*r*r-R(sp.Rational(1,4)); K=1-r+4*r*r
    zp=R.zero;op=R.one
    # D = (1/2-r)^2 + (T-Q)^2 = K - 2 TQ
    # V^2 = D(4-D) lives in the TQ subfield.
    G=(4*K-K*K-4*A*B,zp,zp,4*K-8)
    los=(op,A,B,A*B)
    rad=((A,),(B,zp),G)
    mult={}
    for i in range(8):
        for j in range(8):
            e=(i^j)&3
            a=los[(i&j)&3]
            if i&j&4:
                mult[i,j]=tuple((e^k,a*v*los[e&k]) for k,v in enumerate(G) if v)
            else:
                mult[i,j]=((i^j,a),)
    def prod(a,b):
        z=[zp for _ in a]
        for i,x in enumerate(a):
            if x:
                for j,y in enumerate(b):
                    if y:
                        for k,c in mult[i,j]:z[k]+=x*y*c
        return tuple(z)
    def halfnorm(a,j):
        n=2**j;x,y=a[:n],a[n:]
        return tuple(b-c for b,c in zip(prod(x,x),prod(prod(y,y),rad[j])))
    class K2:
        __slots__=('v',)
        def __init__(self,y):
            self.v=y.v if isinstance(y,K2) else y if isinstance(y,tuple) else (R(y),)+(zp,)*7
        def __add__(a,b):return K2(tuple(x+y for x,y in zip(a.v,K2(b).v)))
        __radd__=__add__
        def __neg__(a):return K2(tuple(-x for x in a.v))
        def __sub__(a,b):return a+-K2(b)
        def __rsub__(a,b):return K2(b)+-a
        def __mul__(a,b):return K2(prod(a.v,K2(b).v))
        __rmul__=__mul__
        def __pow__(a,n):
            assert n>=0;z=K2(1)
            for _ in range(n):z=z*a
            return z
        def __bool__(a):return any(a.v)
        def __hash__(a):return hash(a.v)
        def __eq__(a,b):return a.v==K2(b).v
        def norm(a):
            d=a.v
            for j in (2,1,0):d=halfnorm(d,j)
            assert bool(d[0])==bool(a)
            return d[0].monic() if d[0] else d[0]
    def basis(k):return K2(tuple(op if i==k else zp for i in range(8)))
    zero=K2(0);one=K2(1);rg=K2(r);hh=K2(half)
    T=basis(1);S=basis(2);gg=basis(4)
    k0=hh-rg;h0=T-S
    D=k0**2+h0**2
    CS=h0*gg+k0*D;SS=h0*gg-k0*D
    CG=k0*gg-h0*D;SG=k0*gg+h0*D
    X=((zero,zero),(-2*D*rg,-2*D*T),(CS-D,SG-2*D*T),(-D,-2*D*S),(D,-2*D*S),(D-CS,SG-2*D*T),(2*D*rg,-2*D*T))
    assert D*(4-D)==K2(G+(zp,)*4)
    def add(A,B):return A[0]+B[0],A[1]+B[1]
    def sub(A,B):return A[0]-B[0],A[1]-B[1]
    def sc(A,c):return A[0]*c,A[1]*c
    def dot(A,B):return A[0]*B[0]+A[1]*B[1]
    def dist(A,B):return dot(sub(A,B),sub(A,B))
    def cross(A,B):return A[0]*B[1]-A[1]*B[0]
    def clean(p):
        for f in (r,r-half,1-r,1+r):
            while p and not p.rem(f):p=p.exquo(f)
        return p.monic() if p else p
    @lru_cache(None)
    def norm(x):
        return clean(x.norm())
    @lru_cache(None)
    def phase0(f):
        if f.degree()<=0:return ()
        out=[]
        for q,n in sp.Poly(f.as_expr(),sp.Symbol('r'),domain=sp.QQ).factor_list()[1]:
            for (l,h),m in q.intervals(eps=sp.Rational(1,10**42),inf=0,sup=sp.Rational(1,2)):
                if h<=0 or l>=sp.Rational(1,2):continue
                out.append((q.monic(),l,h))
        return tuple(out)
    def add_phases(P):
        out=set()
        for p in P:
            for f,_ in p.factor_list()[1]:
                out.update(phase0(f.monic()))
        return out
    L=list(dict.fromkeys(dist(u,v) for u,v in combinations(X,2)))
    assert len(L)==8

    assert A.gcd(A.diff(r)).degree()==B.gcd(B.diff(r)).degree()==A.gcd(B).degree()==0
    assert not G[1] and not G[2]
    n0=(G[0]*G[0]-A*B*G[3]*G[3])
    assert n0 and any(e%2 for f,e in n0.factor_list()[1])
    scale0=2*D
    assert all(dist(X[i],X[(i+1)%7])==scale0**2 for i in range(7))
    labels={}
    w0='ABCCBAD'
    for i in range(7):
        for tag,L0 in ((w0[i],dist(X[i],X[(i+2)%7])),(''.join(sorted(w0[i]+w0[(i+1)%7])),dist(X[i],X[(i+3)%7]))):
            if tag in labels:assert labels[tag]==L0
            labels[tag]=L0
    assert labels['D']==labels['AB']
    assert len(L)==8
    print('d-ab','eight labels','degree-eight tower','norm factor degrees/multiplicities',tuple((f.degree(),e) for f,e in n0.factor_list()[1]),flush=True)

check_d_ab()

def check_c_bc():
    #!/usr/bin/env python3
    """Exact D-short/AD-long reflected C7 shard, C=r+1/2."""
    import sympy as sp
    from sympy.polys.rings import ring
    from sympy.polys.domains import QQ
    from functools import lru_cache
    from itertools import combinations,product
    from collections import Counter


    R,r=ring('r',QQ)
    half=R(sp.Rational(1,2));zp=R.zero;op=R.one
    A=1-r*r; B=7-8*r
    D=4*(1-r); M=(1-r)*(1-4*r)
    G=(D*D-M*M-A*B,zp,zp,-2*M)
    los=(op,A,B,A*B)
    rad=((A,),(B,zp),G)
    mult={}
    for i in range(8):
        for j in range(8):
            e=(i^j)&3
            a=los[(i&j)&3]
            if i&j&4:
                mult[i,j]=tuple((e^k,a*v*los[e&k]) for k,v in enumerate(G) if v)
            else:
                mult[i,j]=((i^j,a),)
    def prod(a,b):
        z=[zp for _ in a]
        for i,x in enumerate(a):
            if x:
                for j,y in enumerate(b):
                    if y:
                        for k,c in mult[i,j]:z[k]+=x*y*c
        return tuple(z)
    def halfnorm(a,j):
        n=2**j;x,y=a[:n],a[n:]
        return tuple(b-c for b,c in zip(prod(x,x),prod(prod(y,y),rad[j])))
    class K2:
        __slots__=('v',)
        def __init__(self,y):
            self.v=y.v if isinstance(y,K2) else y if isinstance(y,tuple) else (R(y),)+(zp,)*7
        def __add__(a,b):return K2(tuple(x+y for x,y in zip(a.v,K2(b).v)))
        __radd__=__add__
        def __neg__(a):return K2(tuple(-x for x in a.v))
        def __sub__(a,b):return a+-K2(b)
        def __rsub__(a,b):return K2(b)+-a
        def __mul__(a,b):return K2(prod(a.v,K2(b).v))
        __rmul__=__mul__
        def __pow__(a,n):
            assert n>=0;z=K2(1)
            for _ in range(n):z=z*a
            return z
        def __bool__(a):return any(a.v)
        def __hash__(a):return hash(a.v)
        def __eq__(a,b):return a.v==K2(b).v
        def norm(a):
            d=a.v
            for j in (2,1,0):d=halfnorm(d,j)
            assert bool(d[0])==bool(a)
            return d[0].monic() if d[0] else d[0]
    def basis(k):return K2(tuple(op if i==k else zp for i in range(8)))
    zero=K2(0);one=K2(1);rg=K2(r);hh=K2(half)
    gam=basis(1);q0=basis(2);V0=basis(4)
    RQ=K2(M)+gam*q0;SQ=RQ+(rg-hh)*K2(D)
    EQ=rg*K2(D)+RQ-rg*SQ
    Scale=K2(D*A);Rsc=K2(A)*RQ;Tsc=K2(A)*V0
    Ssc=K2(A)*SQ;Usc=EQ*gam;Csc=rg*Scale;Gsc=Scale*gam
    assert Usc**2+Ssc**2==Scale**2
    domain=[rg-hh,RQ,hh*K2(D)-RQ]
    dom=Scale*hh
    X=((zero,zero),(-Rsc,-Tsc),(Csc-dom,Usc-Tsc),(-dom,Usc-Tsc-Gsc),(dom,Usc-Tsc-Gsc),(dom-Csc,Usc-Tsc),(Rsc,-Tsc))
    def add(A,B):return A[0]+B[0],A[1]+B[1]
    def sub(A,B):return A[0]-B[0],A[1]-B[1]
    def sc(A,c):return A[0]*c,A[1]*c
    def dot(A,B):return A[0]*B[0]+A[1]*B[1]
    def dist(A,B):return dot(sub(A,B),sub(A,B))
    def cross(A,B):return A[0]*B[1]-A[1]*B[0]
    def clean(p):
        for f in (r,r-half,1-r,1+r):
            while p and not p.rem(f):p=p.exquo(f)
        return p.monic() if p else p
    @lru_cache(None)
    def norm(x):
        return clean(x.norm())
    @lru_cache(None)
    def phase0(f):
        if f.degree()<=0:return ()
        out=[]
        for q,n in sp.Poly(f.as_expr(),sp.Symbol('r'),domain=sp.QQ).factor_list()[1]:
            for (l,h),m in q.intervals(eps=sp.Rational(1,10**42),inf=0,sup=sp.Integer(1)):
                if h<=0 or l>=sp.Integer(1):continue
                out.append((q.monic(),l,h))
        return tuple(out)
    def add_phases(P):
        out=set()
        for p in P:
            for f,_ in p.factor_list()[1]:
                out.update(phase0(f.monic()))
        return out
    L=list(dict.fromkeys(dist(u,v) for u,v in combinations(X,2)))
    assert len(L)==8

    assert A.gcd(A.diff(r)).degree()==B.gcd(B.diff(r)).degree()==A.gcd(B).degree()==0
    assert not G[1] and not G[2]
    n0=(G[0]*G[0]-A*B*G[3]*G[3])
    assert n0 and any(e%2 for f,e in n0.factor_list()[1])
    scale0=Scale
    assert all(dist(X[i],X[(i+1)%7])==scale0**2 for i in range(7))
    labels={}
    w0='ABCCBAD'
    for i in range(7):
        for tag,L0 in ((w0[i],dist(X[i],X[(i+2)%7])),(''.join(sorted(w0[i]+w0[(i+1)%7])),dist(X[i],X[(i+3)%7]))):
            if tag in labels:assert labels[tag]==L0
            labels[tag]=L0
    assert labels['C']==labels['BC']
    assert len(L)==8
    print('c-bc','eight labels','degree-eight tower','norm factor degrees/multiplicities',tuple((f.degree(),e) for f,e in n0.factor_list()[1]),flush=True)

check_c_bc()

def check_a_ad():
    #!/usr/bin/env python3
    """Exact D-short/AD-long reflected C7 shard, C=r+1/2."""
    import sympy as sp
    from sympy.polys.rings import ring
    from sympy.polys.domains import QQ
    from functools import lru_cache
    from itertools import combinations,product
    from collections import Counter


    R,r=ring('r',QQ)
    half=R(sp.Rational(1,2));zp=R.zero;op=R.one
    A=1-r*r; B=(3-4*r*r)*(4*r*r+1)
    M=8*r**3-6*r+2
    G=(16-M*M-4*A*B,zp,zp,-4*M)
    los=(op,A,B,A*B)
    rad=((A,),(B,zp),G)
    mult={}
    for i in range(8):
        for j in range(8):
            e=(i^j)&3
            a=los[(i&j)&3]
            if i&j&4:
                mult[i,j]=tuple((e^k,a*v*los[e&k]) for k,v in enumerate(G) if v)
            else:
                mult[i,j]=((i^j,a),)
    def prod(a,b):
        z=[zp for _ in a]
        for i,x in enumerate(a):
            if x:
                for j,y in enumerate(b):
                    if y:
                        for k,c in mult[i,j]:z[k]+=x*y*c
        return tuple(z)
    def halfnorm(a,j):
        n=2**j;x,y=a[:n],a[n:]
        return tuple(b-c for b,c in zip(prod(x,x),prod(prod(y,y),rad[j])))
    class K2:
        __slots__=('v',)
        def __init__(self,y):
            self.v=y.v if isinstance(y,K2) else y if isinstance(y,tuple) else (R(y),)+(zp,)*7
        def __add__(a,b):return K2(tuple(x+y for x,y in zip(a.v,K2(b).v)))
        __radd__=__add__
        def __neg__(a):return K2(tuple(-x for x in a.v))
        def __sub__(a,b):return a+-K2(b)
        def __rsub__(a,b):return K2(b)+-a
        def __mul__(a,b):return K2(prod(a.v,K2(b).v))
        __rmul__=__mul__
        def __pow__(a,n):
            assert n>=0;z=K2(1)
            for _ in range(n):z=z*a
            return z
        def __bool__(a):return any(a.v)
        def __hash__(a):return hash(a.v)
        def __eq__(a,b):return a.v==K2(b).v
        def norm(a):
            d=a.v
            for j in (2,1,0):d=halfnorm(d,j)
            assert bool(d[0])==bool(a)
            return d[0].monic() if d[0] else d[0]
    def basis(k):return K2(tuple(op if i==k else zp for i in range(8)))
    zero=K2(0);one=K2(1);rg=K2(r);hh=K2(half)
    tau=basis(1);q0=basis(2);G0=basis(4)
    CQ=K2(M)+2*tau*q0;SQ=CQ+4*rg-2
    EQ=2-2*rg-4*rg**2+rg*CQ
    Scale=K2(4*A);Rsc=rg*Scale;Tsc=tau*Scale
    Ssc=K2(A)*SQ;Usc=EQ*tau;Csc=K2(A)*CQ;Gsc=K2(A)*G0
    assert Usc**2+Ssc**2==Scale**2
    domain=[CQ-2,4-CQ]
    dom=Scale*hh
    X=((zero,zero),(-Rsc,-Tsc),(Csc-dom,Usc-Tsc),(-dom,Usc-Tsc-Gsc),(dom,Usc-Tsc-Gsc),(dom-Csc,Usc-Tsc),(Rsc,-Tsc))
    def add(A,B):return A[0]+B[0],A[1]+B[1]
    def sub(A,B):return A[0]-B[0],A[1]-B[1]
    def sc(A,c):return A[0]*c,A[1]*c
    def dot(A,B):return A[0]*B[0]+A[1]*B[1]
    def dist(A,B):return dot(sub(A,B),sub(A,B))
    def cross(A,B):return A[0]*B[1]-A[1]*B[0]
    def clean(p):
        for f in (r,r-half,1-r,1+r):
            while p and not p.rem(f):p=p.exquo(f)
        return p.monic() if p else p
    @lru_cache(None)
    def norm(x):
        return clean(x.norm())
    @lru_cache(None)
    def phase0(f):
        if f.degree()<=0:return ()
        out=[]
        for q,n in sp.Poly(f.as_expr(),sp.Symbol('r'),domain=sp.QQ).factor_list()[1]:
            for (l,h),m in q.intervals(eps=sp.Rational(1,10**42),inf=0,sup=sp.Rational(1,2)):
                if h<=0 or l>=sp.Rational(1,2):continue
                out.append((q.monic(),l,h))
        return tuple(out)
    def add_phases(P):
        out=set()
        for p in P:
            for f,_ in p.factor_list()[1]:
                out.update(phase0(f.monic()))
        return out
    L=list(dict.fromkeys(dist(u,v) for u,v in combinations(X,2)))
    assert len(L)==8

    assert A.gcd(A.diff(r)).degree()==B.gcd(B.diff(r)).degree()==A.gcd(B).degree()==0
    assert not G[1] and not G[2]
    n0=(G[0]*G[0]-A*B*G[3]*G[3])
    assert n0 and any(e%2 for f,e in n0.factor_list()[1])
    scale0=Scale
    assert all(dist(X[i],X[(i+1)%7])==scale0**2 for i in range(7))
    labels={}
    w0='ABCCBAD'
    for i in range(7):
        for tag,L0 in ((w0[i],dist(X[i],X[(i+2)%7])),(''.join(sorted(w0[i]+w0[(i+1)%7])),dist(X[i],X[(i+3)%7]))):
            if tag in labels:assert labels[tag]==L0
            labels[tag]=L0
    assert labels['A']==labels['AD']
    assert len(L)==8
    print('a-ad','eight labels','degree-eight tower','norm factor degrees/multiplicities',tuple((f.degree(),e) for f,e in n0.factor_list()[1]),flush=True)

check_a_ad()

def check_ab_cc():
    #!/usr/bin/env python3
    """Exact D-short/AD-long reflected C7 shard, C=r+1/2."""
    import sympy as sp
    from sympy.polys.rings import ring
    from sympy.polys.domains import QQ
    from functools import lru_cache
    from itertools import combinations,product
    from collections import Counter


    R,r=ring('r',QQ)
    half=R(sp.Rational(1,2));zp=R.zero;op=R.one
    A=1-r*r; B=(2*r-1)**2-R(sp.Rational(1,4));K=4*r*r-5*r+2
    G=(4*K-K*K-4*A*B,zp,zp,4*K-8)
    los=(op,A,B,A*B)
    rad=((A,),(B,zp),G)
    mult={}
    for i in range(8):
        for j in range(8):
            e=(i^j)&3
            a=los[(i&j)&3]
            if i&j&4:
                mult[i,j]=tuple((e^k,a*v*los[e&k]) for k,v in enumerate(G) if v)
            else:
                mult[i,j]=((i^j,a),)
    def prod(a,b):
        z=[zp for _ in a]
        for i,x in enumerate(a):
            if x:
                for j,y in enumerate(b):
                    if y:
                        for k,c in mult[i,j]:z[k]+=x*y*c
        return tuple(z)
    def halfnorm(a,j):
        n=2**j;x,y=a[:n],a[n:]
        return tuple(b-c for b,c in zip(prod(x,x),prod(prod(y,y),rad[j])))
    class K2:
        __slots__=('v',)
        def __init__(self,y):
            self.v=y.v if isinstance(y,K2) else y if isinstance(y,tuple) else (R(y),)+(zp,)*7
        def __add__(a,b):return K2(tuple(x+y for x,y in zip(a.v,K2(b).v)))
        __radd__=__add__
        def __neg__(a):return K2(tuple(-x for x in a.v))
        def __sub__(a,b):return a+-K2(b)
        def __rsub__(a,b):return K2(b)+-a
        def __mul__(a,b):return K2(prod(a.v,K2(b).v))
        __rmul__=__mul__
        def __pow__(a,n):
            assert n>=0;z=K2(1)
            for _ in range(n):z=z*a
            return z
        def __bool__(a):return any(a.v)
        def __hash__(a):return hash(a.v)
        def __eq__(a,b):return a.v==K2(b).v
        def norm(a):
            d=a.v
            for j in (2,1,0):d=halfnorm(d,j)
            assert bool(d[0])==bool(a)
            return d[0].monic() if d[0] else d[0]
    def basis(k):return K2(tuple(op if i==k else zp for i in range(8)))
    zero=K2(0);one=K2(1);rg=K2(r);hh=K2(half)
    gam=basis(1);q0=basis(2);V0=basis(4)
    k0=rg-hh;h0=q0-gam;D=k0**2+h0**2
    Scale=2*D;Rsc=h0*V0-k0*D;Tsc=k0*V0+h0*D
    Ssc=h0*V0+k0*D;Usc=k0*V0-h0*D;Csc=rg*Scale;Gsc=gam*Scale
    assert Usc**2+Ssc**2==Scale**2
    domain=[rg-hh,h0,Rsc,hh*Scale-Rsc,Usc]
    dom=Scale*hh
    X=((zero,zero),(-Rsc,-Tsc),(Csc-dom,Usc-Tsc),(-dom,Usc-Tsc-Gsc),(dom,Usc-Tsc-Gsc),(dom-Csc,Usc-Tsc),(Rsc,-Tsc))
    def add(A,B):return A[0]+B[0],A[1]+B[1]
    def sub(A,B):return A[0]-B[0],A[1]-B[1]
    def sc(A,c):return A[0]*c,A[1]*c
    def dot(A,B):return A[0]*B[0]+A[1]*B[1]
    def dist(A,B):return dot(sub(A,B),sub(A,B))
    def cross(A,B):return A[0]*B[1]-A[1]*B[0]
    def clean(p):
        for f in (r,r-half,1-r,1+r):
            while p and not p.rem(f):p=p.exquo(f)
        return p.monic() if p else p
    @lru_cache(None)
    def norm(x):
        return clean(x.norm())
    @lru_cache(None)
    def phase0(f):
        if f.degree()<=0:return ()
        out=[]
        for q,n in sp.Poly(f.as_expr(),sp.Symbol('r'),domain=sp.QQ).factor_list()[1]:
            for (l,h),m in q.intervals(eps=sp.Rational(1,10**42),inf=0,sup=sp.Integer(1)):
                if h<=0 or l>=sp.Integer(1):continue
                out.append((q.monic(),l,h))
        return tuple(out)
    def add_phases(P):
        out=set()
        for p in P:
            for f,_ in p.factor_list()[1]:
                out.update(phase0(f.monic()))
        return out
    L=list(dict.fromkeys(dist(u,v) for u,v in combinations(X,2)))
    assert len(L)==8

    assert A.gcd(A.diff(r)).degree()==B.gcd(B.diff(r)).degree()==A.gcd(B).degree()==0
    assert not G[1] and not G[2]
    n0=(G[0]*G[0]-A*B*G[3]*G[3])
    assert n0 and any(e%2 for f,e in n0.factor_list()[1])
    scale0=Scale
    assert all(dist(X[i],X[(i+1)%7])==scale0**2 for i in range(7))
    labels={}
    w0='ABCCBAD'
    for i in range(7):
        for tag,L0 in ((w0[i],dist(X[i],X[(i+2)%7])),(''.join(sorted(w0[i]+w0[(i+1)%7])),dist(X[i],X[(i+3)%7]))):
            if tag in labels:assert labels[tag]==L0
            labels[tag]=L0
    assert labels['AB']==labels['CC']
    assert len(L)==8
    print('ab-cc','eight labels','degree-eight tower','norm factor degrees/multiplicities',tuple((f.degree(),e) for f,e in n0.factor_list()[1]),flush=True)

check_ab_cc()

def check_ad_bc():
    #!/usr/bin/env python3
    """Exact D-short/AD-long reflected C7 shard, C=r+1/2."""
    import sympy as sp
    from sympy.polys.rings import ring
    from sympy.polys.domains import QQ
    from functools import lru_cache
    from itertools import combinations,product
    from collections import Counter


    R,r=ring('r',QQ)
    half=R(sp.Rational(1,2));zp=R.zero;op=R.one
    A=1-r*r; B=(3+2*r-4*r*r)*(4*r*r-2*r+1)
    D=R(4); M=8*r**3-4*r*r-6*r+2
    G=(D*D-M*M-4*A*B,zp,zp,-4*M)
    los=(op,A,B,A*B)
    rad=((A,),(B,zp),G)
    mult={}
    for i in range(8):
        for j in range(8):
            e=(i^j)&3
            a=los[(i&j)&3]
            if i&j&4:
                mult[i,j]=tuple((e^k,a*v*los[e&k]) for k,v in enumerate(G) if v)
            else:
                mult[i,j]=((i^j,a),)
    def prod(a,b):
        z=[zp for _ in a]
        for i,x in enumerate(a):
            if x:
                for j,y in enumerate(b):
                    if y:
                        for k,c in mult[i,j]:z[k]+=x*y*c
        return tuple(z)
    def halfnorm(a,j):
        n=2**j;x,y=a[:n],a[n:]
        return tuple(b-c for b,c in zip(prod(x,x),prod(prod(y,y),rad[j])))
    class K2:
        __slots__=('v',)
        def __init__(self,y):
            self.v=y.v if isinstance(y,K2) else y if isinstance(y,tuple) else (R(y),)+(zp,)*7
        def __add__(a,b):return K2(tuple(x+y for x,y in zip(a.v,K2(b).v)))
        __radd__=__add__
        def __neg__(a):return K2(tuple(-x for x in a.v))
        def __sub__(a,b):return a+-K2(b)
        def __rsub__(a,b):return K2(b)+-a
        def __mul__(a,b):return K2(prod(a.v,K2(b).v))
        __rmul__=__mul__
        def __pow__(a,n):
            assert n>=0;z=K2(1)
            for _ in range(n):z=z*a
            return z
        def __bool__(a):return any(a.v)
        def __hash__(a):return hash(a.v)
        def __eq__(a,b):return a.v==K2(b).v
        def norm(a):
            d=a.v
            for j in (2,1,0):d=halfnorm(d,j)
            assert bool(d[0])==bool(a)
            return d[0].monic() if d[0] else d[0]
    def basis(k):return K2(tuple(op if i==k else zp for i in range(8)))
    zero=K2(0);one=K2(1);rg=K2(r);hh=K2(half)
    gam=basis(1);q0=basis(2);V0=basis(4)
    RQ=K2(M)+2*gam*q0;SQ=RQ+(rg-hh)*K2(D)
    EQ=2+2*rg*RQ-rg*SQ
    Scale=K2(D*A);Rsc=K2(A)*RQ;Tsc=K2(A)*V0
    Ssc=K2(A)*SQ;Usc=EQ*gam;Csc=rg*Scale;Gsc=Scale*gam
    assert Usc**2+Ssc**2==Scale**2
    domain=[rg-hh,RQ,hh*K2(D)-RQ]
    dom=Scale*hh
    X=((zero,zero),(-Rsc,-Tsc),(Csc-dom,Usc-Tsc),(-dom,Usc-Tsc-Gsc),(dom,Usc-Tsc-Gsc),(dom-Csc,Usc-Tsc),(Rsc,-Tsc))
    def add(A,B):return A[0]+B[0],A[1]+B[1]
    def sub(A,B):return A[0]-B[0],A[1]-B[1]
    def sc(A,c):return A[0]*c,A[1]*c
    def dot(A,B):return A[0]*B[0]+A[1]*B[1]
    def dist(A,B):return dot(sub(A,B),sub(A,B))
    def cross(A,B):return A[0]*B[1]-A[1]*B[0]
    def clean(p):
        for f in (r,r-half,1-r,1+r):
            while p and not p.rem(f):p=p.exquo(f)
        return p.monic() if p else p
    @lru_cache(None)
    def norm(x):
        return clean(x.norm())
    @lru_cache(None)
    def phase0(f):
        if f.degree()<=0:return ()
        out=[]
        for q,n in sp.Poly(f.as_expr(),sp.Symbol('r'),domain=sp.QQ).factor_list()[1]:
            for (l,h),m in q.intervals(eps=sp.Rational(1,10**42),inf=0,sup=sp.Integer(1)):
                if h<=0 or l>=sp.Integer(1):continue
                out.append((q.monic(),l,h))
        return tuple(out)
    def add_phases(P):
        out=set()
        for p in P:
            for f,_ in p.factor_list()[1]:
                out.update(phase0(f.monic()))
        return out
    L=list(dict.fromkeys(dist(u,v) for u,v in combinations(X,2)))
    assert len(L)==8

    assert A.gcd(A.diff(r)).degree()==B.gcd(B.diff(r)).degree()==A.gcd(B).degree()==0
    assert not G[1] and not G[2]
    n0=(G[0]*G[0]-A*B*G[3]*G[3])
    assert n0 and any(e%2 for f,e in n0.factor_list()[1])
    scale0=Scale
    assert all(dist(X[i],X[(i+1)%7])==scale0**2 for i in range(7))
    labels={}
    w0='ABCCBAD'
    for i in range(7):
        for tag,L0 in ((w0[i],dist(X[i],X[(i+2)%7])),(''.join(sorted(w0[i]+w0[(i+1)%7])),dist(X[i],X[(i+3)%7]))):
            if tag in labels:assert labels[tag]==L0
            labels[tag]=L0
    assert labels['AD']==labels['BC']
    assert len(L)==8
    print('ad-bc','eight labels','degree-eight tower','norm factor degrees/multiplicities',tuple((f.degree(),e) for f,e in n0.factor_list()[1]),flush=True)

check_ad_bc()
