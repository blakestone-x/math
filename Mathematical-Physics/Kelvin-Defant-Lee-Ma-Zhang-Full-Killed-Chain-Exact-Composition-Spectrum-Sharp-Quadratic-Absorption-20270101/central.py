# Independent exact real-root fixture check using full matrix and candidate polynomial.
from checker import *
def candidate(ws,m,mus,scale):
    cc=Counter(ws[0]); pol=S.Poly(z,z)
    for a,M in cc.items():
        q=M-1; b=sum(v for c,v in cc.items() if c>a)
        alpha=mus[a]*(1-mus[a]); dim=q+2*b
        if q<2 or not alpha: continue
        d=[1]*(q-1); d[q//2-1]+=b
        prev={0:Fraction(1)}; cur={0:Fraction(1)}
        for g in d:
            nxt=dict(cur)
            for power,vv in prev.items():nxt[power+2*g]=nxt.get(power+2*g,0)-alpha*vv
            prev,cur=cur,nxt
        pp=sum(S.Rational(vv.numerator,vv.denominator)*scale**power*z**(dim-power) for power,vv in cur.items())
        pol*=S.Poly(pp,z)
    return pol
count,eqcount=0,0
for q,mmax in [(2,5),(3,3)]:
    plist=[tuple(Fraction(x,4) for x in v) for v in [(0,4) if q==2 else (0,2,4),(2,2) if q==2 else (2,2,2),(1,3) if q==2 else (1,3,2)]]
    for m in range(1,mmax+1):
        for _,ws in words(m+1,q).items():
            for mus in plist:
                mat,scale=actual(ws,m,mus)
                p=S.Poly(mat.charpoly(z).as_expr(),z).sqf_part()
                can=candidate(ws,m,mus,scale).sqf_part()
                # Candidate nonzero roots are actual full roots; disregard its artificial zero.
                cp=can.exquo(S.Poly(z,z)) if can.eval(0)==0 else can
                assert p.rem(cp).is_zero
                iv=p.intervals(eps=S.Rational(1,10000))
                (l,r),_=iv[-1]  # Perron maximum real root >=0
                if l==r:
                    assert can.eval(l)==0
                else:
                    assert can.count_roots(l,r)==1
                # For exact equality compare max root of simple fair path scaled by common denominator.
                fair=S.zeros(m)
                for i in range(m-1):fair[i,i+1]=fair[i+1,i]=S.Rational(scale,2)
                f=S.Poly(fair.charpoly(z).as_expr(),z).sqf_part()
                (L,R),_=f.intervals(eps=S.Rational(1,10000))[-1]
                g=S.gcd(p,f)
                eq=g.eval(L)==0 if L==R else g.count_roots(L,R)>0
                cc=Counter(ws[0]); mono=(len(cc)==1 and mus[next(iter(cc))]==Fraction(1,2))
                odd=(m%2==1 and m>=3 and len(cc)==2 and cc[min(cc)]==m and mus[min(cc)]==Fraction(1,2))
                expected=m==1 or mono or odd
                assert eq==expected,(q,m,ws[0],mus,eq,expected)
                count+=1;eqcount+=int(bool(eq))
print('exact fixed-composition largest-real-root and equality cases:',count,'equality fixtures:',eqcount)
