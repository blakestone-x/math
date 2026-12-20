"""Check circuit extension, record law and counting obstruction. Requires NumPy."""
import numpy as np
from itertools import product, combinations
from math import pi, sqrt
rng = np.random.default_rng(613202621)
I = np.eye(2, dtype=complex)
ket = np.array([0,1,-1,0],complex)/sqrt(2)
rho = np.outer(np.kron(ket,ket), np.kron(ket,ket))
def close(a,b,eps=3e-10):
    assert np.max(np.abs(np.asarray(a)-np.asarray(b)))<eps, (a,b)
def root(a):
    t,u=np.linalg.eigh(a)
    assert min(t)>-1e-12
    return (u*np.sqrt(np.maximum(t,0))) @ u.conj().T
def singlet(a,b):
    return (ket.conj() @ np.kron(a,b) @ ket).real
def outcomes(d):
    p=np.array([[singlet(a,b) for b in d] for a in d])
    assert p.min()>-1e-12
    w=np.einsum('ij,kl->ijkl',p,p)
    close(w.sum(),1)
    return w
for m in (2,3,4,7):
    for iteration in range(30):
        c=rng.normal(size=(2*m,2))+1j*rng.normal(size=(2*m,2))
        v=np.linalg.qr(c)[0].reshape(m,2,2)
        d=[u.conj().T @ u for u in v]
        close(sum(d),I)
        k=I.copy()
        for j in range(m):
            k1=root(sum(d[j+1:])) if j<m-1 else I*0
            L=k1 @ np.linalg.inv(k)
            assert np.linalg.norm(L,ord=2)<1
            close(k.conj().T @ (I-L.conj().T@L) @ k,d[j])
            close(L@k,k1)
            k=k1
        w=outcomes(d)
        hits=np.zeros((m+2,m+2))
        obs=np.zeros_like(hits)
        for lo in range(m):
            for hi in range(lo,m):
                val=np.linalg.det(sum(d[lo:hi+1])).real**2
                hits[lo+1,hi+1]=val
                close(w[(slice(lo,hi+1),)*4].sum(),val)
        for item in product(range(m),repeat=4):
            obs[min(item)+1,max(item)+1]+=w[item]
        for i in range(1,m+1):
            for j in range(i,m+1):
                close(obs[i,j],hits[i,j]-hits[i+1,j]-hits[i,j-1]+hits[i+1,j-1])
        Z=sum(z*A for z,A in zip(rng.random(m),d))
        ZZ=np.kron(Z,Z)
        close(np.trace(rho@np.kron(ZZ,ZZ)),np.linalg.det(Z)**2)
print("120 random noncommuting routes, extension, losses, all windows and exact span law passed")
a,b,h,nu=.005,.505,.49,.99
def plus(theta):
    x,z=np.sin(theta),np.cos(theta)
    return (I+nu*np.array([[z,x],[x,-z]]))/2
s=0
for i,j in product(range(2),repeat=2):
    alpha,beta=[0,pi/4][i],[pi/8,-pi/8][j]
    P,Q=plus(alpha),plus(beta)
    d=[a*I,h*P,h*(I-P),(b-a-h)*I,h*Q,h*(I-Q),(1-b-h)*I]
    close(sum(d),I)
    assert min(np.linalg.eigvalsh(e).min() for e in d)>0
    w=outcomes(d)
    event=corr=0
    for t in product(range(7),repeat=4):
        if sum(q in (1,2) for q in t)==2 and sum(q in (4,5) for q in t)==2:
            event+=w[t]
            corr+=w[t]*(-1)**(t.count(1)+t.count(4))
    close(event,6*h**4)
    close(corr/event,nu**4*(1+2*np.cos(alpha-beta)**2)/3)
    s+=(-1)**(i*j)*corr/event
    print(f"settings {i}{j}  H={event:.9f}  parity correlation={corr/event:.9f}")
close(s,nu**4*(4+2*sqrt(2))/3)
classical=max(x*(u+v)+y*(u-v) for x,y,u,v in product([-1,1],repeat=4))
assert s>classical==2
print(f"4 x 2401 labelled records enumerated, S={s:.10f}, bound={classical}, TV floor={event*(s-2)/8:.10f}")
# Auxiliary check of Haar sampling via QR. Use a disjoint pair from each batch.
c=rng.normal(size=(40000,4,2))+1j*rng.normal(size=(40000,4,2))
v=np.linalg.qr(c)[0][:,:2,:]
e=v.conj().transpose(0,2,1)@v
l=np.linalg.eigvalsh(e[::2]-e[1::2])
hits=np.mean(l[:,0]*l[:,1]>0)
assert abs(hits-.1)<.012
print(f"Independent Haar QR sampler, 20000 pairs, comparable fraction={hits:.5f}, theoretical 0.1")
# Unconditional obstruction. Three losses, no selection or conditioning.
s=0
for i,j in product(range(2),repeat=2):
    alpha,beta=[0,pi/3][i],[pi/6,-pi/6][j]
    E,F=plus(alpha)/2,I-plus(beta)/2
    d=[E,F-E,I-F]
    assert min(np.linalg.eigvalsh(e).min() for e in d)>0
    w=outcomes(d)
    result=np.zeros(5)
    for t in product(range(3),repeat=4):
        result[t.count(1)]+=w[t]
    cor=result @ np.array([1,-1,1,-1,1])
    close(cor,np.linalg.det(I-2*(F-E))**2)
    close(cor,nu**4*np.cos((alpha-beta)/2)**4)
    print(f"three bins {i}{j}  parity={cor:.10f}  law=",result)
    s+=(-1)**(i*j)*cor
close(s,nu**4*(17/16+3*sqrt(3)/4))
assert s>2.26
print(f"4 x 81 unconditioned records enumerated, S={s:.10f}, bound=2, TV floor={(s-2)/8:.10f}")
for r in range(2,501):
    u=np.arccos(3**(-1/(16*r)))
    assert 0<u<pi/6
    v=3*np.cos(u)**(2*r)-np.cos(3*u)**(2*r)
    assert v>=8*3**(-9/8)>2
print("Cosine inequality checked at 499 ranks, limiting universal TV floor",3**(-9/8)-.25)
# Compare the serial loss instrument's effects with a compiled measurement tree.
def split_tree(ds,K,depth):
    if len(ds)==1:
        close(K.conj().T @ K,ds[0])
        return depth
    cut=len(ds)//2
    halves=ds[:cut],ds[cut:]
    Ginv=np.linalg.inv(root(sum(ds)))
    pair=[root(sum(part)) @ Ginv for part in halves]
    close(sum(L.conj().T @ L for L in pair),I)
    return max(split_tree(part,L@K,depth+1) for part,L in zip(halves,pair))
for m in (2,3,4,5,11,32,117,1023,1024):
    c=rng.normal(size=(2*m,2))+1j*rng.normal(size=(2*m,2))
    v=np.linalg.qr(c)[0].reshape(m,2,2)
    depth=split_tree([u.conj().T @ u for u in v],I,0)
    assert depth==(m-1).bit_length()
print("Balanced measurement trees matched all leaf effects at 9 sizes, 1024 labels in 10 rounds")
