import sys,json,itertools
from collections import Counter
import sympy as sp
x=sp.symbols('x')
LO=sp.Rational(17,10); HI=sp.Rational(2)
def poly(A):
    return sp.Poly.from_list(list(map(int,reversed(A))),x,domain=sp.QQ)
def modval(g,a,p):
    s=0
    for c in g.all_coeffs():
        n,d=c.as_numer_denom()
        s=(s*a+int(n)*pow(int(d),-1,p))%p
    return s
def locations(w,x,p):
    A=[(0,0)]; B=[(2,0)]
    U=[(2,0),(x,1)]
    for k in range(2,len(w)+1):
        U.append(tuple((x*b-a)%p for a,b in zip(U[-2],U[-1])))
    for j,c in enumerate(w):
        a,b=U[j]; e,f=U[j+1]
        if c=='L':
            h,k=A[-1]; A.append(((h+a-e)%p,(k+b-f)%p))
        else:
            h,k=B[-1]; B.append(((h+e-a)%p,(k+f-b)%p))
    return A+B
def finite(w,f,labels):
    hidden=8-len(labels)
    assert 0<=hidden<=2 and 8>2+2*hidden
    if hidden:
        P=lambda q:sp.Poly(q,x,domain=sp.QQ).rem(f)
        AA=[(P(0),P(0))];BB=[(P(2),P(0))]
        powers=[(P(2),P(0)),(P(x),P(1))]
        for j in range(2,len(w)+1):
            powers.append(tuple((P(x)*b-a).rem(f) for a,b in zip(powers[-2],powers[-1])))
        for j,c in enumerate(w):
            a,b=powers[j]; e,g=powers[j+1]
            if c=='L':
                h,k=AA[-1];AA.append(((h+a-e).rem(f),(k+b-g).rem(f)))
            else:
                h,k=BB[-1];BB.append(((h+e-a).rem(f),(k+g-b).rem(f)))
        S=AA+BB
        TM=P(4-x*x)
        tnorm=lambda q:(q[0]**2+TM*q[1]**2).rem(f)
    for p0 in sp.primerange(101,10000):
        p=int(p0)
        # Skip a prime in any coefficient denominator.
        if any(int(c.as_numer_denom()[1])%p==0 for g in [f]+labels for c in g.all_coeffs()): continue
        for a in range(p):
            if modval(f,a,p): continue
            M=(4-a*a)%p
            if M==0: continue
            LM={4*modval(g,a,p)%p:g*4 for g in labels}
            L=set(LM)
            if len(L)!=len(labels) or 0 in L or 4 not in L: continue
            L.discard(4)
            Q=locations(w,a,p)
            if len(set(Q))!=len(Q): continue
            cand=set();tcand=set()
            seen=0
            for ids in itertools.combinations(range(len(Q)),3):
                u,v,z=[Q[i] for i in ids]
                row=lambda q:(2*(u[0]-q[0]),2*M*(u[1]-q[1]))
                A,B=row(v); C,D=row(z); det=(A*D-B*C)%p
                if not det: continue
                inv=pow(det,-1,p)
                norm=lambda q:(q[0]**2+M*q[1]**2)%p
                dif=lambda s,t:((s[0]-t[0])**2+M*(s[1]-t[1])**2)%p
                seen+=1
                if hidden:
                    tu,tv,tz=[S[i] for i in ids]
                    trow=lambda q:(2*(tu[0]-q[0]),2*TM*(tu[1]-q[1]))
                    tA,tB=trow(tv);tC,tD=trow(tz)
                    tinv=sp.invert((tA*tD-tB*tC).rem(f),f)
                for l,m,n in itertools.chain(itertools.product(L,repeat=3),[(0,0,0)] if hidden else []):
                    e=m-l-norm(v)+norm(u); g=n-l-norm(z)+norm(u)
                    q=((D*e-B*g)*inv%p,(A*g-C*e)*inv%p)
                    if q in Q:
                        if hidden:
                            if l and dif(q,u)!=l:
                                print("AUDIT shifted base recipe",p,a,ids,l,m,n,q)
                                continue
                            r,s,t=((LM[j] for j in (l,m,n)) if l else (P(0),P(0),P(0)))
                            E=s-r-tnorm(tv)+tnorm(tu);G=t-r-tnorm(tz)+tnorm(tu)
                            vq=(((tD*E-tB*G)*tinv).rem(f),((tA*G-tC*E)*tinv).rem(f))
                            assert vq==S[Q.index(q)]
                        continue
                    vals={dif(q,vv) for vv in Q}
                    # The residue of a hidden length can be 0, 4, or an old value.
                    if len(vals-L)>hidden:continue
                    cand.add(q)
                    if hidden:
                        r,s,t=( (LM[j] for j in (l,m,n)) if l else (P(0),P(0),P(0)) )
                        E=s-r-tnorm(tv)+tnorm(tu);G=t-r-tnorm(tz)+tnorm(tu)
                        vq=(((tD*E-tB*G)*tinv).rem(f),((tA*G-tC*E)*tinv).rem(f))
                        assert tuple(modval(y,a,p) for y in vq)==q
                        tcand.add(vq)
                if not hidden:return p,a,len(cand)
            if seen==56:return p,a,len(tcand)
    raise AssertionError(('no reduction prime',w,f))
def sign_at(f,g):
    assert not g.is_zero
    assert f.count_roots(LO,HI)==1 and f.eval(LO)!=0 and f.eval(HI)!=0
    lo,hi=LO,HI
    if f.eval(lo)*f.eval(hi)>=0:
        raise AssertionError(('non-simple or endpoints',f))
    while g.count_roots(lo,hi):
        m=(lo+hi)/2
        if f.eval(m)==0:return sp.sign(g.eval(m))
        if f.eval(lo)*f.eval(m)<0:hi=m
        else:lo=m
    return sp.sign(g.eval((lo+hi)/2))
rows=json.load(sys.stdin)
assert len(rows)==8 and sum(len(r[2]) for r in rows.values())==28
found={}; bad=Counter(); finite_rows=0; hidden_rows=0
for w,(P,n,S) in rows.items():
    P=list(map(poly,P))
    factors=set()
    for R in S:
        for ff,e in sp.factor_list(poly(R['r']))[1]:
            f=ff.monic()
            if not f.count_roots(LO,HI): continue
            assert f.count_roots(LO,HI)==1 and f.eval(LO)*f.eval(HI)!=0
            factors.add(f)
    for f in sorted(factors,key=str):
        residual=[g.rem(f) for g in P]
        if any(g.is_zero for g in residual) or any(a != poly([1]) and b==poly([1]) for a,b in zip(P,residual)):
            bad['zero or added unit']+=1;continue
        L=sorted(set(residual),key=str)
        if any(sign_at(f,g-poly([1]))>0 for g in L if g!=poly([1])):
            bad['longer than unit']+=1;continue
        assert len(L) in [6,8],(w,f,L)
        finite_rows+=1
        hidden_rows+=len(L)<8
        p,a,k=finite(w,f,L)
        print(w, str(f.as_expr()), p,a,k,flush=True)
        found[w]=max(found.get(w,0),k)
        assert k<=4,('still possible',w,f,p,a,k)
print('removed phase factors:',dict(sorted(bad.items())))
print('max candidate sizes:',found)
assert bad=={'longer than unit':9} and finite_rows==17 and hidden_rows==1
print('finite rows:',finite_rows,'hidden-palette rows:',hidden_rows,'global max:',max(found.values()))
