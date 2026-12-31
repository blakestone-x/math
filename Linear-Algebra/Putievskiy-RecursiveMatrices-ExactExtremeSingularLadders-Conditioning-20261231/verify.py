"""Independent exact rank/factorization diagnostics and high-precision singular probes."""
import sympy as S
import mpmath as mp

def block(gamma,u,v,W,B,r):
    p,q=W.shape
    N=S.zeros(1+r*p,1+r*q)
    ll=[S.Rational(1,B)**t for t in range(r)]
    N[0,0]=gamma*sum(ll)
    for t,l in enumerate(ll):
        N[1+t*p:1+(t+1)*p,0]=l*u
        N[0,1+t*q:1+(t+1)*q]=l*v.T
        N[1+t*p:1+(t+1)*p,1+t*q:1+(t+1)*q]=l*W
    return N

def test(name,gamma,u,v,W,B,delta):
    k=W.rank()
    for r in (1,2,3,4):
        N=block(gamma,u,v,W,B,r)
        assert N.rank()==r*k+delta
        # Sympy rational Moore-Penrose inverse (independent of paper's Schur formula).
        P=N.pinv()
        assert N*P*N==N and P*N*P==P
        assert (N*P).T==N*P and (P*N).T==P*N
    print(name,"exact ranks/Penrose identities r=1..4")
    if not k:return
    ss=[mp.mpf(str(x.evalf(75))) for x in W.singular_values() if x!=0]
    want=sorted([z*B**t for t in range(8) for z in ss])[:min(3,8*k)]
    for r in (4,8,12):
        N=block(gamma,u,v,W,B,r)
        MM=mp.matrix([[mp.mpf(str(N[i,j].p))/mp.mpf(str(N[i,j].q)) for j in range(N.cols)] for i in range(N.rows)])
        sv=mp.svd(MM,compute_uv=False)
        rank=r*k+delta
        vals=[sv[rank-1-j]*mp.mpf(B)**(r-1) for j in range(min(len(want),rank))]
        err=max(abs(x-y) for x,y in zip(vals,want))
        print("  r",r,"scaled bottom",", ".join(mp.nstr(x,12) for x in vals),"max abs error",mp.nstr(err,6))
mp.mp.dps=80
cases=[
 ("full W, nonsingular border",S.Integer(7),S.Matrix([2,-1]),S.Matrix([3,5]),S.diag(4,1),9,1),
 ("full W, zero Schur border",S.Rational(-7,2),S.Matrix([2,-1]),S.Matrix([3,5]),S.diag(4,1),9,0),
 ("rank-one W, two null borders",S.Integer(2),S.Matrix([3,4]),S.Matrix([5,6]),S.diag(2,0),9,2),
 ("rectangular W, one null border",S.Integer(3),S.Matrix([2,5]),S.Matrix([1,0,0]),S.Matrix([[2,0,0],[0,0,0]]),12,1),
 ("zero W, two borders",S.Integer(4),S.Matrix([2,3]),S.Matrix([1,2]),S.zeros(2,2),9,2),
]
for args in cases:test(*args)
