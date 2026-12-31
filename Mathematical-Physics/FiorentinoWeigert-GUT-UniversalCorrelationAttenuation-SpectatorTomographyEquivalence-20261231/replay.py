"""Independent numerical checks of the literal complementary-bipartition axioms.
Formal proofs, including explicit spectator failure, are in paper.md."""
import numpy as np
import sympy as S
rng=np.random.default_rng(1922)
def trace_A(r,a,b):
    return np.trace(r.reshape(a,b,a,b),axis1=0,axis2=2)
def trace_B(r,a,b):
    return np.trace(r.reshape(a,b,a,b),axis1=1,axis2=3)
def resetA(t,p,r,a,b):
    s=np.trace(r).real
    if s<=1e-15:return np.zeros_like(r)
    op=np.kron(p,np.eye(b)); alpha=np.trace(op@r).real
    x=trace_A(op@r@op,a,b)
    return np.kron(np.eye(a)/a,t*x+(1-t)*alpha/s*trace_A(r,a,b))
def resetB(t,q,r,a,b):
    s=np.trace(r).real
    if s<=1e-15:return np.zeros_like(r)
    op=np.kron(np.eye(a),q); beta=np.trace(op@r).real
    x=trace_B(op@r@op,a,b)
    return np.kron(t*x+(1-t)*beta/s*trace_B(r,a,b),np.eye(b)/b)
def state(d):
    g=rng.normal(size=(d,d))+1j*rng.normal(size=(d,d));r=g@g.conj().T
    return r/np.trace(r).real*rng.uniform(.1,1)
def proj(d,k):
    z=rng.normal(size=(d,d))+1j*rng.normal(size=(d,d));u,_=np.linalg.qr(z)
    return u[:,:k]@u[:,:k].conj().T
checks=0
for dA,dB in [(1,3),(2,2),(2,3),(3,4),(4,2)]:
 for j in range(50):
    t=rng.uniform();r=state(dA*dB);p=proj(dA,rng.integers(0,dA+1));q=proj(dB,rng.integers(0,dB+1))
    ap=resetA(t,p,r,dA,dB);bq=resetB(t,q,r,dA,dB)
    alpha=np.trace(np.kron(p,np.eye(dB))@r).real
    beta=np.trace(np.kron(np.eye(dA),q)@r).real
    w=t*np.trace(np.kron(p,q)@r).real+(1-t)*alpha*beta/np.trace(r).real
    athenb=resetB(t,q,ap,dA,dB);bthena=resetA(t,p,bq,dA,dB)
    assert np.max(abs(athenb-bthena))<1e-12
    assert abs(np.trace(ap)-alpha)<1e-12
    assert abs(np.trace(athenb)-w)<1e-12
    assert np.min(np.linalg.eigvalsh(ap))>-1e-12
    complement=resetA(t,np.eye(dA)-p,r,dA,dB)
    assert np.max(abs(trace_A(ap+complement,dA,dB)-trace_A(r,dA,dB)))<1e-12
    assert np.max(abs(resetA(t,p,.4*r,dA,dB)-.4*ap))<1e-12
    checks+=6
print(checks,'numerical complementary-bipartition checks passed')
# Exact spectator obstruction.
t=S.symbols('t',real=True)
C_A_then_B=S.diag(t*(1-t)**2/4+(1-t)**3/8,t*(1-t)/4+(1-t)**3/8)
C_B_then_A=S.diag(C_A_then_B[1,1],C_A_then_B[0,0])
assert S.simplify(C_A_then_B-C_B_then_A-t*t*(1-t)*S.diag(-1,1)/4)==S.zeros(2)
print('Exact spectator obstruction verified.')
