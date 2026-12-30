#!/usr/bin/env python3
"""Exact Abel/standard continued fractions and Pell certificates.
Requires SymPy; all computations rational or in prime fields.
"""
import sympy as s
x=s.symbols("x")
QQ=s.QQ
periodicP=s.Poly(x**3-4*x**2-8*x+32,x,domain=QQ)
periodicR=periodicP**2+s.Poly(1024*x,x,domain=QQ)
t=s.Rational(20,3)
w=(t-4)/(4*t**3)
nonP=s.Poly(x**3+t*x**2-x/(4*w)+1/w,x,domain=QQ)
nonR=nonP**2+s.Poly(x/w**2,x,domain=QQ)

def check(P,R,cap,expect_terminal,verbose=False):
    assert R.degree()==6 and P.degree()==3 and R.LC()==P.LC()**2
    assert s.gcd(R,R.diff()).degree()==0
    dom=P.domain
    poly=lambda u:s.Poly(u,x,domain=dom)
    r=P
    sm,ss=poly(1),R-P**2
    # standard convergent initialization for a0=P:
    fprev,f=poly(1),P
    gprev,g=poly(0),poly(1)
    word=[]
    for i in range(cap+1):
        assert R-r*r==sm*ss
        d=ss.degree()
        assert d in (0,1,2)
        if d==0:
            assert expect_terminal==i
            norm=f*f-R*g*g
            assert norm.degree()==0 and not norm.is_zero
            assert f.degree()==3+sum(word)
            print("terminal",i,"s",ss.as_expr(),"N",f.degree(),
                  "norm",norm.as_expr(),"jumps",[i for i,v in enumerate(word) if v==2])
            return word
        if i==cap:
            assert expect_terminal is None
            return word
        mu,eps=r.div(ss)
        a,rem=(P+r).div(ss)
        assert a==2*mu and a.degree()==3-d
        word.append(a.degree())
        fprev,f=f,a*f+fprev
        gprev,g=g,a*g+gprev
        rn=r-2*eps
        sn=sm+4*eps*mu
        assert R-rn*rn==ss*sn
        if verbose: print(i,"s",s.factor(ss.as_expr()),"eps_zero",eps.is_zero)
        r,sm,ss=rn,ss,sn
    raise AssertionError("unreachable")

def red(P,p):
    return s.Poly.from_dict({k:int(v.p)*pow(int(v.q),-1,p)%p for k,v in P.terms()},x,modulus=p)

print("periodic R =",periodicR.as_expr())
print("disc =",periodicR.discriminant())
word=check(periodicP,periodicR,21,21,verbose=True)
assert ''.join(map(str,word))=="211211111121111112112"
print("word =",''.join(map(str,word)))
print("nonperiodic monic R =",nonR.as_expr())
print("disc =",nonR.discriminant())
word=check(nonP,nonR,36,None)
assert [i for i,v in enumerate(word) if v==2]==[0,3,10,25,35]
print("prefix jumps =",[i for i,v in enumerate(word) if v==2])
for p,m,N in [(7,71,83),(11,170,187)]:
    P,R=red(nonP,p),red(nonR,p)
    assert R.LC()==1 and s.gcd(R,R.diff()).degree()==0
    print("prime",p, "R",R.as_expr(),"gcd",s.gcd(R,R.diff()).as_expr())
    word=check(P,R,m,m)
    assert sum(word)+3==N
print("PASS")
