
import sympy as S
from itertools import combinations
x,y,z,u,h=S.symbols('x y z u h')
N=list(range(5)); U=(x,y,z); Phi=sum(u**j for j in N)
pow=[S.rem(u**j,Phi,u) for j in N]
def reducing(A):return S.rem(S.expand(A),Phi,u)
rt5=reducing(1+2*(u+pow[4])); assert reducing(rt5**2)==5
lo=(3-rt5)/2;hi=(3+rt5)/2
ds=[(i,(i+2)%5) for i in N]
A=((0,),(0,1),(0,2))
Ycases=[(),((0,1),(S.Rational(3,2),S.Rational(1,4))),((lo,hi),(hi,lo))]
total=0
for Ys,extras in zip(A,Ycases):
    typ={frozenset((i,(i+1)%5)):0 for i in N}
    for j,e in enumerate(ds):typ[frozenset(e)]=1 if j in Ys else 2
    def d(i,j):return 0 if i==j else U[typ[frozenset((i,j))]]
    G=S.Matrix([[d(0,i)+d(0,j)-d(i,j) for j in N[1:]] for i in N[1:]])
    fs=[S.expand(G.extract(J,J).det().subs(x,1)) for J in combinations(range(4),3)]
    B=S.groebner(fs,y,z,domain=S.QQ)
    zs=B.polys[-1].as_expr()
    if Ys==(0,1):
        assert S.expand(zs-(z-1)**2*(z+1)*(4*z-1)*(z*z-3*z+1)/4)==0
        rhs=B.polys[0].as_expr();assert S.degree(rhs,y)==1
        assert list(B)==[rhs,zs]
        assert rhs.coeff(y)==1
        for a,b in [(lo,lo),(hi,hi)]+list(extras):assert reducing(rhs.subs({y:a,z:b}))==0
    else:
        assert S.expand(zs-(z+1)*(z*z-3*z+1))==0
        rhs=(y-z)*(y+z-3)
        assert B.contains(rhs)
        if Ys==(0,):
            assert B.contains((y-z)*(z+1))
    print("P5 split mask / anomalous nonnegative ratio count:",Ys,len(extras))
    for qyy,qzz in extras:
        def dk(i,j):return reducing(S.sympify(d(i,j)).subs({x:1,y:qyy,z:qzz}))
        real={i:reducing((dk(0,i)+1-dk(1,i))/2) for i in N}
        dsq={i:reducing(dk(0,i)-real[i]**2) for i in N}
        ref=next(i for i in N if dsq[i]!=0)
        D=dsq[ref]
        imag={i:reducing(((dk(0,i)+dk(0,ref)-dk(i,ref))/2-real[i]*real[ref])*S.invert(D,Phi,u)) for i in N}
        if D.is_Rational:
            assert D in (S.Rational(3,4),S.Rational(15,16))
            def norm(W):return reducing(S.rem(S.expand(W),h*h+D,h))
            HH=h
        else:
            assert any(reducing(D-(5+sg*rt5)/8)==0 for sg in (-1,1))
            def norm(W):return reducing(W)
            HH=next(v for j in (1,2) if norm((v:=(pow[j]-pow[-j])/2)**2+D)==0)
        def conj(W):return norm(W.subs({u:pow[-1],h:-h},simultaneous=True))
        for o in (1,-1):
            m={i:norm(real[i]+o*imag[i]*HH) for i in N}
            assert all(norm((m[i]-m[j])*conj(m[i]-m[j])-dk(i,j))==0 for i,j in combinations(N,2))
            for k in (1,2):
                T={t:[] for t in range(3)}
                for i,j in combinations(N,2):
                    pos=typ[frozenset((i,j))]
                    T[pos].append(norm((m[i]-m[j])**2*(pow[(-k*i)%5]+pow[(-k*j)%5])))
                Df=[norm(zp-v[0]) for v in T.values() for zp in v[1:]]
                test=any(norm(a*conj(b)-conj(a)*b)!=0 for a,b in combinations(Df,2))
                assert test,(Ys,qyy,qzz,o,k)
                total+=1
assert total==16,total
print("anomalous phase / embedding / angular-step cases eliminated:",total)
