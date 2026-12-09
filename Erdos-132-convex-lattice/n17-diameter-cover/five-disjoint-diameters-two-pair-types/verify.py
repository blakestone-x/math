
import sympy as S
from sympy.polys.rings import ring
from itertools import product,combinations
from collections import Counter
from functools import lru_cache
K=S.QQ.algebraic_field(S.sqrt(5));s=K.from_sympy(S.sqrt(5))
R,x=ring('x',K)
one=K.one;zero=K.zero
cc=(s-one)/4
aa=(5-s)/2;bb=(5+s)/2
z=x*x
d=(1+x)**2
old=[z*aa,R(aa),z*bb,R(bb),1+z-x*((s+1)/2),1+z+x*((s-1)/2)]
V=[(one,zero),(zero,one)]
for _ in range(3):
    V.append(tuple(2*cc*V[-1][i]-V[-2][i] for i in range(2)))
E=[(R(a),R(b)) for a,b in V]+[(-x*a,-x*b) for a,b in V]
def dot(a,b):return a[0]*b[0]+a[1]*b[1]+(a[0]*b[1]+a[1]*b[0])*cc
def dist(a,b):
    c=tuple(a[i]-b[i] for i in range(2));return dot(c,c)
def invmat(T):
    a,b,c=(V[i] for i in T)
    p=tuple(a[i]-b[i] for i in range(2));q=tuple(a[i]-c[i] for i in range(2))
    M=tuple(tuple(2*dot(e,f) for e in V[:2]) for f in (p,q))
    det=M[0][0]*M[1][1]-M[0][1]*M[1][0]
    assert det
    return (M[1][1]/det,-M[0][1]/det,-M[1][0]/det,M[0][0]/det)
def candidate(T,i,j,k):
    a,b,c,d=invmat(T);v=old[j]-old[i];w=old[k]-old[i]
    return (v*a+w*b,v*c+w*d)
def sgn(a):
    vals=a.to_list()
    if not vals:return 0
    A=vals[-1];B=vals[-2] if len(vals)>1 else S.QQ.zero
    if A>=0 and B>=0:return 1
    if A<=0 and B<=0:return -1
    f=A*A-5*B*B
    assert f
    return (1 if A>0 else -1)*(1 if f>0 else -1)
def countroots(f,L=K.from_sympy(S.Rational(9,10)),H=K.one):
    seq=[f,f.diff(x)]
    while p:=-(seq[-2]%seq[-1]):seq.append(p)
    def v(t):
        s=[z for a in seq if (z:=sgn(a.evaluate(x,t)))]
        return sum(a!=b for a,b in zip(s,s[1:]))
    return v(L)-v(H)-int(not f.evaluate(x,H))
@lru_cache(maxsize=None)
def fact(f):
    return tuple(p for p,k in f.factor_list()[1])
def palette(D,f=None):
    if f is not None:
        ext={p%f for p in D}; known={p%f for p in old}
        return not (R.zero in ext or d%f in ext) and len(ext-known)<=1
    return not(R.zero in D or d in D) and len(set(D)-set(old))<=1
def extension():
    counts=Counter()
    for T in [(0,1,2),(0,1,3)]:
      for i,j,k in product(range(6),repeat=3):
        P=candidate(T,i,j,k);D=[dist(P,a) for a in E];a=T[0]
        f=D[a]-old[i]
        if not f:
            assert R.zero in D and d in D
            counts['identically existing endpoint']+=1
            continue
        counts['nonzero radius']+=1
        if f.degree()==0:counts['constant radius']+=1;continue
        F=fact(f.monic())
        for g in F:
            counts['factor']+=1
            if not palette(D,g):counts['factor palette rejection']+=1;continue
            n=countroots(g)
            assert n==0,(T,i,j,k,g,n)
            counts['factor no real root']+=1
    assert counts=={'constant radius':12,'factor':806,'factor no real root':8,
                    'factor palette rejection':798,'identically existing endpoint':8,
                    'nonzero radius':424}
    print("two-anchor-triple-orbit extension chart counts:",sorted(counts.items()))
    print("physical isolate candidates:",0)

def pair_profiles():
    # Inherit the signed-factor convention of the immutable four-diameter
    # audit; this replay also checks the two additional invariants.
    from collections import defaultdict
    from itertools import permutations
    a,b,c,d=rb=S.symbols("a b c d")
    X=S.symbols("x1:5")
    G=S.Matrix([[2,1+a-b,1+c-d],[1+a-b,2*a,a+c-1],[1+c-d,a+c-1,2*c]])
    f=S.expand(-G.det()/2)
    def box_sign(h):
        if S.Poly(h,*X).total_degree()>1:return False
        v=[h.subs(dict(zip(X,q))) for q in product((0,1),repeat=4)]
        return (min(v)>=0 and max(v)>0) or (max(v)<=0 and min(v)<0)
    def pats(w=(0,), k=1):
        if len(w)==4:
            yield w,k;return
        for j in range(k+1):yield from pats(w+(j,),max(k,j+1))
    def inv(w):
        a,b,c,d=(X[j] for j in w)
        return tuple(map(S.expand,((a+d-b-c)**2,a+b+c+d,(a-d)**2+(c-b)**2)))
    groups=defaultdict(list)
    for w,k in pats():
        for p in permutations(range(k)):
            z=tuple(p[i] for i in w)
            g=f.subs(dict(zip(rb,(X[j] for j in z))),simultaneous=True)
            fs=[S.Poly(q,*X).monic().as_expr()
                for q,e in S.factor_list(g)[1] if not box_sign(q)]
            assert len(fs)==1,(w,p,fs)
            assert fs[0].free_symbols==set(X[:k])
            groups[k,fs[0]].append(inv(z))
    assert Counter(k for k,g in groups)=={1:1,2:4,3:6,4:3}
    assert sum(map(len,groups.values()))==75
    for (k,g),J in groups.items():
        for z in J:
            for a,b in zip(z,J[0]):
                assert S.rem(S.expand(a-b),g,*X)==0,(k,g,J[0],z)
    print("single-pair equality patterns / labeled assignments / factor classes:",15,75,len(groups))
    print("factor invariant audit: projective cosine-square, midpoint distance-square, projection-energy")

def positivity_audit():
    z=S.symbols('z');r=S.sqrt(5);phi=(1+r)/2
    A=3-phi;c=phi/2;p=(phi-1)/2;K=1+phi
    D=4*z-(K-z)**2
    E1=c*(K-z)-1+(A-1)*z
    E2=1+z+p*(K-z)-A
    E3=K*z-1-p*(K-z)
    assert S.expand(E1**2-(1-c*c)*D-(5-2*r)*(z-1)*(z-(7+3*r)/2))==0
    assert S.expand(E2**2-(1-p*p)*D-(5-r)/2*(z-1)*(z-(7+r)/2))==0
    assert S.expand(E3**2-(1-p*p)*D-(5+2*r)*(z-1)**2)==0
    print("three exact cross-ring separation identities: verified")

pair_profiles()
positivity_audit()
extension()
