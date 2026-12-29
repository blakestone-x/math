#!/usr/bin/env python3
"""Numerical compatibility checks for the Gaussian measurement capacity formula.
Requires numpy, scipy. All covariances in (Q_1,...,Q_m,P_1,...,P_m)
order, [Q,P]=i, vacuum I/2, H=R^T R/2, information in natural logs.
Multistart local optimization supports, but does not prove, global optimality.
"""
from __future__ import annotations
import numpy as np
from scipy.optimize import minimize, brentq
from scipy.linalg import block_diag
from math import log, sqrt

np.set_printoptions(precision=9,suppress=True,linewidth=120)

def symplectic(m):
    I=np.eye(m); O=np.zeros((m,m))
    return np.block([[O,I],[-I,O]])

def pure_cov(p,m,product_only=False):
    """Every pure covariance is exp(2A)/2 for real symmetric AJ=-JA.
    Here A=[[X,Z],[Z,-X]], X,Z symmetric; optional product restriction."""
    X=np.zeros((m,m)); Z=np.zeros((m,m))
    ij=[(i,j) for i in range(m) for j in range(i,m) if not product_only or i==j]
    k=len(ij)
    for a,(i,j) in enumerate(ij):
        X[i,j]=X[j,i]=p[a]; Z[i,j]=Z[j,i]=p[k+a]
    A=np.block([[X,Z],[Z,-X]])
    vals,V=np.linalg.eigh(A)
    return (V*(0.5*np.exp(2*vals)))@V.T

def project_feasible(p,m,E,product_only=False):
    """Scaling the logarithmic pure covariance toward vacuum keeps purity."""
    if np.trace(pure_cov(p,m,product_only))<=2*E:return p
    t=brentq(lambda x:np.trace(pure_cov(x*p,m,product_only))-2*E,0.,1.)
    return p*t*(1-1e-11)

def waterfill(K,s):
    """Max over D>=0 with tr D=s of 1/2 log det(K+D)/det(K)."""
    lam,V=np.linalg.eigh(K); s=max(0.,float(s))
    if s<=1e-14:return 0.,np.zeros_like(K)
    for j in range(1,len(lam)+1):
        level=(s+lam[:j].sum())/j
        if j==len(lam) or level<=lam[j]:break
    d=np.maximum(level-lam,0.)
    D=(V*d)@V.T
    return 0.5*np.log1p(d/lam).sum(),D

def information(G,Y,E,homodyne=False):
    slack=2*E-np.trace(G)
    if homodyne:
        D=np.zeros_like(G); D[0,0]=max(0.,slack)
        return 0.5*np.log1p(D[0,0]/(G[0,0]+Y)),D
    return waterfill(G+Y,slack)

def optimize(m,Y,E,homodyne=False,product_only=False,seed=20261229,starts=18):
    dim=2*m if product_only else m*(m+1)
    rng=np.random.default_rng(seed)
    seeds=[np.zeros(dim)]
    for _ in range(starts-1):
        p=rng.normal(size=dim)*rng.uniform(.05,.75)
        seeds.append(project_feasible(p,m,E,product_only))
    def objective(p):
        G=pure_cov(p,m,product_only)
        return -information(G,Y,E,homodyne)[0]
    def feasible(p):return 2*E-np.trace(pure_cov(p,m,product_only))
    results=[]
    for p0 in seeds:
        x=minimize(objective,p0,method="SLSQP",bounds=[(-3,3)]*dim,
                   constraints=[{"type":"ineq","fun":feasible}],
                   options={"maxiter":300,"ftol":1e-12})
        p=project_feasible(x.x,m,E,product_only)
        G=pure_cov(p,m,product_only)
        C,D=information(G,Y,E,homodyne)
        results.append((C,G,D,x.success))
    best=max(results,key=lambda a:a[0])
    return best,results

def hom_formula(beta,E):
    # Rationalized form also includes beta=0: sqrt-minus-one over 2beta.
    return log((4*E+2*beta)/(sqrt(1+8*E*beta+4*beta*beta)+1))
def het_threshold(beta_q,beta_p):
    q,p=sorted((beta_q,beta_p))
    return 0.5*(p-q+sqrt(p/q))
def het_formula(beta_q,beta_p,E):
    q,p=sorted((beta_q,beta_p))
    if E<het_threshold(q,p):
        return hom_formula(q,E)
    return log((E+(q+p)/2)/(sqrt(q*p)+0.5))

def receipt(result,m,E,Y,homodyne):
    C,G,D,ok=result; A=G+D; J=symplectic(m)
    assert np.linalg.norm(G@J@G-J/4)<1e-7
    assert np.trace(A)/2<=E+1e-8
    assert np.linalg.eigvalsh(D).min()>-1e-10
    assert np.linalg.eigvalsh(A+1j*J/2).min()>-1e-8
    if not homodyne:
        assert np.linalg.eigvalsh(2*Y+1j*J).min()>-1e-8
        _,lG=np.linalg.slogdet(G+Y); _,lA=np.linalg.slogdet(A+Y)
        assert abs(C-0.5*(lA-lG))<1e-9
    return C,G,D

def main():
    print("One-mode: nats per use, vacuum energy 0.5")
    for beta,E in [(0.,2.),(.15,.8),(1.,2.),(4.,.55)]:
        res,allres=optimize(1,beta,E,True,starts=10)
        C,G,D=receipt(res,1,E,beta,True)
        expected=hom_formula(beta,E)
        assert abs(C-expected)<5e-8,(C,expected)
        print(f"hom beta={beta:g} E={E:g} formula={expected:.10f} numeric={C:.10f} "
              f"diff={C-expected:+.2e} seed_q={G[0,0]:.8f} seed_p={G[1,1]:.8f} Dq={D[0,0]:.8f}")
    q,p=.2,1.25
    threshold=het_threshold(q,p)
    for bq,bp,E in [(q,p,.9),(q,p,threshold),(q,p,3.),(p,q,.9),(.5,.5,2.)]:
        Y=np.diag([bq,bp]); res,allres=optimize(1,Y,E,starts=14)
        C,G,D=receipt(res,1,E,Y,False)
        expected=het_formula(bq,bp,E)
        assert abs(C-expected)<5e-8,(C,expected)
        print(f"het q={bq:g} p={bp:g} E={E:.6f} threshold={het_threshold(bq,bp):.6f} "
              f"formula={expected:.10f} numeric={C:.10f} diff={C-expected:+.2e} "
              f"mod_rank={np.sum(np.linalg.eigvalsh(D)>1e-7)}")
    m=2; J=symplectic(m); E=1.6
    theta=.55
    R=np.array([[np.cos(theta),-np.sin(theta)],[np.sin(theta),np.cos(theta)]])
    V=np.diag([.65,1.4])
    S0=block_diag(np.diag(np.exp([-1.2,-.65])),np.diag(np.exp([1.2,.65])))
    S=S0@block_diag(R,R)
    Y=S@block_diag(V,V)@S.T
    G0=0.5*S@S.T
    assert np.linalg.norm(S@J@S.T-J)<1e-10
    seedenergy=np.trace(G0)/2
    assert seedenergy>E
    print("\nTwo-mode coupled noise, E=1.6, vacuum energy=1")
    print("Y=");print(Y)
    print("eig(2Y+iJ).min",np.linalg.eigvalsh(2*Y+1j*J).min())
    print("||YJ-JY||_F",np.linalg.norm(Y@J-J@Y))
    print("||[Y_Q,Y_P]||_F",np.linalg.norm(Y[:2,:2]@Y[2:,2:]-Y[2:,2:]@Y[:2,:2]))
    print("unconstrained Williamson-matched seed energy",seedenergy," > E:",seedenergy>E)
    result,allres=optimize(m,Y,E,starts=32)
    C,G,D=receipt(result,m,E,Y,False)
    restricted,_=optimize(m,Y,E,product_only=True,starts=24)
    Cp,Gp,Dp=receipt(restricted,m,E,Y,False)
    # Distinct fixed seed upper/lower comparisons (not a global numerical certificate).
    print("best feasible unrestricted gaussian rate",f"{C:.12f}","nats",f"{C/log(2):.12f}","bits")
    print("best feasible product seed (arbitrary modulation) rate",f"{Cp:.12f}","gap",f"{C-Cp:.12f}")
    print("successful restarts",sum(r[3] for r in allres),"/",len(allres))
    print("rate range",min(r[0] for r in allres),max(r[0] for r in allres))
    print("Gamma=");print(G)
    print("D=");print(D)
    print("trace budget",np.trace(G+D)/2,"modulation eigenvalues",np.linalg.eigvalsh(D))
    print("purity residual",np.linalg.norm(G@J@G-J/4))
    print("physical residual eig(alpha+iJ/2).min",np.linalg.eigvalsh(G+D+1j*J/2).min())
    print("seed energy",np.trace(G)/2,"mod energy",np.trace(D)/2)
    # Explicit feasible upper bound by dropping outer uncertainty/alpha>=Gamma constraints.
    # Noise-free unconstrained minimum output for full joint L=I is the matched seed.
    out_bound,_=waterfill(Y,2*E)
    ub=out_bound+0.5*(np.linalg.slogdet(Y)[1]-np.linalg.slogdet(Y+G0)[1])
    print("loose relaxation bound (not necessary for certificate)",ub)
if __name__=="__main__":
    main()
