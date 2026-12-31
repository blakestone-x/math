import sympy as S
def simp(x): return x.applyfunc(S.simplify) if isinstance(x,S.MatrixBase) else S.simplify(x)
def zero(x): return simp(x)==S.zeros(*x.shape) if isinstance(x,S.MatrixBase) else simp(x)==0
q,k=S.symbols('q k', positive=True)
n=q*q;g=k/2;gam=(1+2*q)*k;lam=-k*(n+q)
a=k*q/2
M=a*S.Matrix([[1,1],[-1,-1]])
assert zero(M*M)
E=S.diag(1,0)
N2=2*M*E*M.T
assert N2!=S.zeros(2)
assert zero(M*N2+N2*M.T)
ul=k*S.sqrt(n-1)/2
ell=S.Matrix([ul,k*(1+q)/2])
K=S.Matrix([[-(n-1)*k/2,ul],[-ul,-((n-2)*k+gam)/2]])
assert zero(K.T*ell-lam/2*ell)
An=S.diag(q,S.sqrt(n-1))
Q=S.Matrix([[0,1],[0,0]])
JN2=k*An*N2*An.T+gam*Q*N2*Q.T
b2=simp((ell.T*JN2*ell)[0]/(ell.T*ell)[0])
assert zero(b2-k**3*q*(n-1)/2)
print('symbolic boundary nilpotent and normalized cubic coefficient PASS')
g=S.sqrt(2)/2;gam=1+2*S.sqrt(11);lam=-4-S.sqrt(11)
def L(j):
    u=g*S.sqrt(j)
    return S.Matrix([[-j,2*u,0],[-u,-(j-1+2*S.sqrt(11)/2+1),u],[0,-2*u,-(j-1+gam)]])
# central entry is -(j+sqrt(11))
def J(j):return S.Matrix([[j,0,gam],[0,S.sqrt(j*(j-1)),0],[0,0,j-1]])
def P(j):
    adj=simp((L(j)-lam*S.eye(3)).adjugate())
    return adj/simp(S.trace(adj))
r=S.sqrt(11)
expected=[
 S.Matrix([3+r/2,-(S.sqrt(110)+S.sqrt(10))/4,S.Rational(5,2)]),
 S.Matrix([-20*r/3,55*S.sqrt(2)/3,-20*r/3]),
 S.Matrix([-110+130*r/3,-110*S.sqrt(6)/3+50*S.sqrt(66)/3,-110+10*r]),
 S.Matrix([S.Rational(1540,3)-140*r,S.Rational(1100,3)-230*r/3,-260*r/3]),
 S.Matrix([-S.Rational(880,27)+40*r/9,220*S.sqrt(2)/9+260*S.sqrt(22)/27,-S.Rational(4840,27)-160*r/3])
]
v=simp(P(5)*S.Matrix([1,0,0]))
assert zero(v-expected[0])
for ix,j in enumerate(range(5,1,-1),1):
    w=simp(J(j)*v)
    if j-1 in (4,1):
        v=simp(P(j-1)*w)
        assert zero(v-expected[ix])
    else:
        v=expected[ix]
        assert zero((lam*S.eye(3)-L(j-1))*v-w)
assert zero(v[0]-(-S.Rational(880,27)+40*r/9))
print('all five exact intermediate radical vectors and nonzero EP3 pole PASS')
