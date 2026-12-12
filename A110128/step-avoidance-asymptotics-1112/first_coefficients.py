"""Symbolic C1/C2 from elementary power sums, with no general expansion routine."""
import sympy as S
b,k,r,s,t,u=S.symbols('b k r s t u')
def ss1(n):return n*(n-1)/2
def ss2(n):return n*(n-1)*(2*n-1)/6
B1=ss1(k)-(ss1(k+b)-ss1(k))
B2=(B1**2+ss2(k)-(ss2(k+b)-ss2(k)))/2
e1=b; e2=b*(b-1)/2
Q2=B2+B1*(2-r-s)*e1+(2-r-s)*e1*k+(r*(r-1)+s*(s-1))*e2+(1-r)*(1-s)*e1**2
def P(F):
    d=S.Poly(S.expand(F),b).degree()
    return S.expand(sum(sum((-1)**(i-j)*S.binomial(i,j)*F.subs(b,j)
                           for j in range(i+1))*t**i/S.factorial(i)
                        for i in range(d+1)))
C1=P((B1+(2-r-s)*b).subs(k,b))+u*t
C2=P(Q2.subs(k,b))+u*P((b*(B1+(2-r-s)*k)).subs(k,b+1))+u*u*P(b*(b+1)/2)
for w,e,f in [(1,r+s-1,(r*(r-1)+s*(s-1))/2),
              (2,2*(r+s-2),2*(r*r+r*s+s*s-2*r-2*s))]:
    assert S.expand(C1.subs({u:-1,t:-w})-e)==0
    assert S.expand(C2.subs({u:-1,t:-w})-f)==0
    assert S.expand(C1.subs(t,w*u)-((1-r-s)*w*u-w*(w-1)*u*u))==0
print('Exact symbolic first two coefficients: directed and absolute formulas pass for arbitrary r,s.')
