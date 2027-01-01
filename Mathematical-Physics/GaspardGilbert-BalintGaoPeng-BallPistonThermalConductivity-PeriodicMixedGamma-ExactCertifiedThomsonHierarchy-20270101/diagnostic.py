import numpy as np
from scipy.special import roots_legendre, eval_jacobi, gamma
from scipy.linalg import eigh
n=320
z,w=roots_legendre(n); s=(z+1)/2; ws=w/2
t=s*s; theta=np.pi*(z+1)/4; wa=w*np.pi/4
y=(1-t[:,None])*np.sin(theta[None,:])**2
rate=2*np.maximum(s[:,None],np.sqrt(y))*wa[None,:]
# Equilibrium dt/(2 sqrt(t)) = ds, arcsine mark mapped to uniform theta.
j=(rate*(y-t[:,None])).sum(1)
stat=(ws*(rate*(y-t[:,None])**2).sum(1)).sum()*gamma(4)/gamma(1.5)/2
print('static diagnostic:',format(stat,'.10f'),'analytic:',format(np.sqrt(2*np.pi),'.10f'))
print('axis/diagonal current:',format(-np.pi,'.9f'),format(4/3,'.9f'),format(-np.pi/2,'.9f'))
h=1-3*t
for m in (1,3,6,10):
    B=np.column_stack([eval_jacobi(k,0,-.5,2*t-1) for k in range(1,m+1)])
    BY=np.stack([eval_jacobi(k,0,-.5,2*y-1) for k in range(1,m+1)],axis=-1)
    D=BY-B[:,None,:]
    G=np.einsum('i,ij,ijk,ijl->kl',ws,rate,D,D)/2
    H=(B.T*ws)@B
    ucoef=np.linalg.solve(G,B.T@(ws*h))
    u=B@ucoef
    Au=((rate[:,:,None]*(B[:,None,:]-BY)).sum(1))@ucoef
    core=2*(ws*h*u).sum()-ucoef@G@ucoef
    residual=(ws*(h-Au)**2).sum()
    conservative=core+256*residual
    print(m, 'Galerkin gap',format(eigh(G,H,eigvals_only=True)[0],'.6g'),
          'inverse trial',format(core,'.10g'),'residual^2',format(residual,'.6g'),
          'a posteriori lower diagnostic',format(np.sqrt(np.pi)/(4*conservative),'.9g'))
print('Quadrature diagnostic only; no certified numerical enclosure inferred.')
