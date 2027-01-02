"""Exact symbolic checks for the two nonline qutrit product profiles."""
import sympy as s
t,w=s.symbols('t w',real=True)
X=s.Matrix([[0,0,1],[1,0,0],[0,1,0]])
Z=s.diag(1,w,w*w)

def test(poly,u,B,norm_remainder,ratios,extra=()):
    def red(q):
        return s.rem(s.rem(s.expand(q),w*w+w+1,w),poly,t)
    def star(q):
        return q.subs(w,w*w)
    def abs2(q):
        q=red(q)
        return red(q*star(q))
    N=red(sum(abs2(a) for a in B)*sum(abs2(a) for a in u))
    assert N==norm_remainder,(N,norm_remainder)
    for q in extra:assert red(q)==0
    for j,r in enumerate(ratios):
        c=B.dot(X**(j//3)*Z**(j%3)*u)
        v=abs2(c)
        assert red(v-r*N)==0,(j,v,r,N)
    print('PASS exact norm and nine squared amplitude identities:',poly)

u=s.Matrix([1,-w*w*t,-w*w*(1-t)])
B=(Z*u).cross(X*u)
test(t**3+3*t**2-6*t+1,u,B,3564*t**2-5022*t+810,
     list(map(s.Rational,['2/3','0','1/2','0','1/6','1/2','1/2','1/2','1/6'])))
u=s.Matrix([1,t-1,-w*t])
B=u.cross(Z*u)
test(t**3-3*t+1,u,B,216*t**2-378*t+108,
     list(map(s.Rational,['0','0','1/2','0','1/2','1/2','1/2','1/2','1/2'])),
     [s.Matrix.hstack(u,Z*u,X*u).det()])
