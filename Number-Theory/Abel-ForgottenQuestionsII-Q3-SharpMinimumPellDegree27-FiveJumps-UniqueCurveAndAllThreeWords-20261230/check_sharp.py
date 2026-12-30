#!/usr/bin/env python3
"""Exact cyclic difference enumeration, degree-27 witnesses, and uniqueness elimination."""
import sympy as s
from itertools import combinations
x=s.symbols("x")

def reflect(j,N): return (1-j)%N
def good(T,N):
    seen={}
    for a in T:
        for b in T:
            if a==b:continue
            d=(a-b)%N
            p=(a,b)
            if d in seen and seen[d] not in (p,(reflect(b,N),reflect(a,N))):
                return False
            seen[d]=p
    return True

def candidates(N):
    assert N%2==1
    center=(N+1)//2
    pairs=[(j,reflect(j,N)) for j in range(3,N-1) if j<reflect(j,N)<N-1]
    return [tuple(sorted([0,1,center,*a,*b])) for a,b in combinations(pairs,2)
            if good([0,1,center,*a,*b],N)]
c25=candidates(25);c27=candidates(27)
assert c25==[]
assert c27==[(0,1,3,10,14,18,25),(0,1,4,6,14,22,24),(0,1,9,12,14,16,19)]
print("N25 candidates",c25)
print("N27 candidates",c27)
target=c27[0]
for T in c27:
    out={}
    for j in T:
        d=(2*j-1)%27
        if s.gcd(d,27)==1:
            inv=pow(d,-1,27)
            out[j]=tuple(sorted(((k+j-1)*inv)%27 for k in T))
    assert set(out.values())==set(c27)
    print("mark choices",T,"to first",[j for j in out if out[j]==target])

def numeric(P,R,expect):
    P,R=s.Poly(P,x,domain=s.QQ),s.Poly(R,x,domain=s.QQ)
    assert R.LC()==1 and s.gcd(R,R.diff()).degree()==0
    r=P;sm,ss=s.Poly(1,x),R-P*P
    fprev,f=s.Poly(1,x),P
    gprev,g=s.Poly(0,x),s.Poly(1,x)
    word=[];roots=[]
    for i in range(20):
        assert R-r*r==sm*ss
        d=ss.degree()
        if d==0:
            assert i==19
            norm=f*f-R*g*g
            assert norm.degree()==0 and not norm.is_zero and f.degree()==27
            break
        assert d in [1,2]
        mu,e=r.div(ss);aq=(P+r).div(ss)[0]
        assert aq==2*mu
        word.append(3-d)
        if d==1:
            norm=f*f-R*g*g
            assert norm.degree()==1 and norm.monic()==ss.monic()
            roots.append((i,-ss.nth(0)/ss.nth(1),f.degree()))
        fprev,f=f,aq*f+fprev
        gprev,g=g,aq*g+gprev
        r,sm,ss=r-2*e,ss,sm+4*e*mu
    else:raise AssertionError("missing terminal")
    assert sum(word)==24 and word.count(2)==5
    assert (0,1,*[j for i,a,j in roots])==expect
    print("R",R.as_expr(),"disc",R.discriminant())
    print("word",''.join(map(str,word)), "norm",norm.as_expr(),"jumps (index, root, deg)",roots)
    return roots
P=x**3+6*x**2+4*x+16
R=s.expand(P**2+256*x)
roots=numeric(P,R,c27[0])
assert set(a for i,a,j in roots)=={0,-2,-4}
assert R.subs(x,0)==256 and R.subs(x,-2)==64 and R.subs(x,-4)==0
for a,expect in [(0,c27[1]),(-2,c27[2])]:
    Rnew=s.Poly(s.cancel(x**6*R.subs(x,a+1/x)/R.subs(x,a)),x,domain=s.QQ)
    # polynomial part sqrt by coefficient matching
    A=Rnew.nth(5)/2;B=(Rnew.nth(4)-A*A)/2;C=(Rnew.nth(3)-2*A*B)/2
    Pnew=x**3+A*x*x+B*x+C
    numeric(Pnew,Rnew.as_expr(),expect)

# Symbolic elimination. Each stage computes before specializing
# the next vanishing leading coefficient, so division remains exact.
W,U,V,h=s.symbols("W U V h")
A=4*V+1;B=16*U-A;C=A**3-64*W
def sym_trace(r,upto):
    sm,ss=s.Integer(1),x
    out=[]
    for i in range(upto+1):
        mu,e=s.div(r,ss,x)
        mu,e=s.factor(mu),s.factor(e)
        out.append((s.factor(s.Poly(ss,x).LC()),s.degree(ss,x),s.factor(e)))
        if i==upto:break
        r,sm,ss=s.factor(r-2*e),ss,s.factor(sm+4*e*mu)
    return out

tr=sym_trace(W*x**3+U*x*x+V*x+1,6)
expected=[1,4*W,-s.Rational(1,4),-4*W*A,-16*W/A**3,A**4*B/(1024*W),-131072*W**3*(8*U-8*V**2-6*V-1)/(A**4*B**3)]
for (lc,d,e),lc0 in zip(tr,expected):
    assert s.cancel(lc-lc0)==0
print("generic LC0..6 verified")

tr=sym_trace(W*x**3+A*(A+1)/16*x*x+V*x+1,9)
expected6=262144*W**3/A**9
expected7=A**11*C/(268435456*W**4)
expected8=-1099511627776*W**7/(A**13*C**2)
expected9=A**14*C*(A**5-64*W*A**2-4096*W**2)/(70368744177664*W**7)
for i,lc0 in zip(range(6,10),[expected6,expected7,expected8,expected9]):
    assert s.cancel(tr[i][0]-lc0)==0
assert tr[6][1]==1
print("specialized LC6..9 verified")
A2=h*(h+1);V2=(A2-1)/4;U2=A2*(A2+1)/16;W2=h*A2**2/64
tr=sym_trace(W2*x**3+U2*x*x+V2*x+1,9)
assert [d for lc,d,e in tr]==[1,2,2,2,2,2,1,2,2,1]
assert s.cancel(tr[9][0]+h**3*(h+1)**5/4)==0
assert s.cancel(tr[9][2]+(h-1)*(h+1)/h**2)==0
print("final central remainder =",tr[9][2])
print("ALL PASS")
