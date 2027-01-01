"""Finite matrix diagnostics; continuous operator theory is proved separately."""
import numpy as np
from scipy.integrate import quad_vec
from scipy.special import gamma
from itertools import product
B=np.array([[4.,.7,-.2],[.7,2.5,.4],[-.2,.4,3.]])
rho=np.array([.9,1.7,1.2]); a=np.array([.18,.69,.18])
M=np.linalg.inv(B)
def density(r):
    R=np.linalg.inv(B+np.diag(rho*r**a*np.exp(1j*np.pi*a)))
    K=R.conj().T@np.diag(rho*r**a*np.sin(np.pi*a))@R/np.pi
    assert np.max(abs(K-K.conj().T))<1e-12
    assert np.min(np.linalg.eigvalsh(K))>-1e-12
    J=-(R-R.conj().T)/(2j*np.pi)
    assert np.max(abs(K-J))<1e-12
    return K
# Integrate after r=exp(x); split sufficiently far into exponentially small log tails.
for z in (0.5,1.5,1+0.8j,0.4-0.6j):
    x=quad_vec(lambda s:density(np.exp(s))*np.exp(s)/(z+np.exp(s)), -170,170,epsabs=1e-10)[0]
    ref=np.linalg.inv(B+np.diag(rho*z**a))
    assert np.linalg.norm(x-ref)<1e-10
# Rescaled kernel convergence, operator coefficient.
ref=a.min()/gamma(1-a.min())*M@np.diag(rho*(a==a.min()))@M
errors=[]
for t in (1e4,1e8,1e16,1e32):
    S=quad_vec(lambda u: np.exp(-u)*t**a.min()*density(u/t),0,80,epsabs=1e-10)[0]
    errors.append(np.linalg.norm(S-ref))
assert all(x>y for x,y in zip(errors,errors[1:]))
assert errors[-1]<2e-6
print('PASS noncommuting positive density and Stieltjes identity; tail errors:', ' '.join(f'{x:.4e}' for x in errors))
# Arithmetic collision groups for alpha_j=beta+j gamma where beta,gamma independent.
groups={}
for k in product(range(10), repeat=3):
    key=(sum(k),k[1]+2*k[2])
    groups.setdefault(key,[]).append(k)
assert all(len({sum(k) for k in ks})==1 for ks in groups.values())
assert any(len(ks)>1 for ks in groups.values())
print('PASS arithmetic groups with collisions preserve total degree:', len(groups), 'groups')
