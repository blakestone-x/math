"""Finite controls on the gate reconstruction. No simulation certifies an
infinite-dimensional exclusion or a uniform bound on appended words."""
import numpy as np
from itertools import product

def check():
    rng=np.random.default_rng(593210)
    def z(shape):
        return rng.normal(size=shape)+1j*rng.normal(size=shape)
    n=400
    inputs=z((n,2,2,2))
    H=np.array([[1.,1.],[1.,-1.]])/np.sqrt(2.)
    def rows(x):return np.einsum('ik,njkl->njil',H,x)
    def columns(x):return np.einsum('ik,nkjl->nijl',H,x)
    assert np.allclose(rows(columns(inputs)),columns(rows(inputs)))
    assert np.allclose(rows(rows(inputs)),inputs)
    # Recover addition by two applications on repeated equal preparations.
    v,w=inputs[:,0,0],inputs[:,0,1]
    def s(v,w):return (v+w)/np.sqrt(2.)
    assert np.allclose(s(s(v,w),s(v,w)),v+w)
    # Verify the signed cyclic rotation ensemble exactly on each coordinate
    # and all quadratic monomials by integer arithmetic.
    rotations=[]
    for i in range(3):
        for signs in product((1,-1),repeat=3):
            if np.prod(signs)==1:
                rotations.append(np.diag(signs)@np.roll(np.eye(3,dtype=int),i,axis=1))
    rotations=np.array(rotations)
    assert (rotations.sum(0)==0).all()
    assert np.allclose(np.linalg.det(rotations),1.)
    for k in range(3):
        for j in range(3):
            basis=np.zeros((3,3),dtype=int)
            basis[k,j]=1
            total=(rotations@basis@rotations.transpose(0,2,1)).sum(0)
            assert np.array_equal(total,np.eye(3,dtype=int)*4*int(j==k))
    # Construct corresponding unitaries from Pauli matrices.
    I=np.eye(2)
    X=np.array([[0,1],[1,0]],complex)
    Y=np.array([[0,-1j],[1j,0]])
    Z=np.diag([1,-1])
    cycle=(I-1j*(X+Y+Z))/2
    unitaries=np.array([s@np.linalg.matrix_power(cycle,i)
                        for s in (I,X,Y,Z) for i in range(3)])
    assert np.allclose(unitaries@unitaries.conj().transpose(0,2,1),I)
    def F(a,words):
        r=words@a
        p=(np.abs(r[:,0])**2).sum(1)/(np.abs(a)**2).sum()
        return np.mean((p-.5)**2)
    worst=0.
    for pair in inputs[:,0]:
        append=np.linalg.qr(z((2,2)))[0]
        val=F(pair,append@unitaries)
        gram=pair@pair.conj().T
        eig=np.linalg.eigvalsh(gram)
        predicted=((eig[1]-eig[0])/sum(eig))**2/12
        worst=max(worst,abs(val-predicted),abs(val-F(pair,unitaries)))
    assert worst<1.e-12
    # The three equiangular pairs attain the lower bound.
    angle=np.arange(3)*2*np.pi/3
    trine=np.array([np.cos(angle),np.sin(angle)]).T
    for i in range(3):
        assert abs(F(trine[[i,(i+1)%3]],unitaries)-1/48)<1.e-12
    print('Gate interchange',n,'arrays, 12 rotation moments exact. Worst unitary error',format(worst,'.4g'))
    # Confirm the common-Hadamard plus independent-swap estimate.
    a=z((n,2,2,2))
    a/=np.linalg.norm(a,axis=(2,3))[:,:,None,None]
    D=(np.abs(a[:,:,0])**2).sum(-1)-.5
    E=(np.abs(rows(a)[:,:,0])**2).sum(-1)-.5
    avg=np.mean([((r[:,0]+sgn*r[:,1])/2)**2 for r in (D,E) for sgn in (-1,1)],axis=0)
    assert avg.max()<=1/16+1e-12
    assert abs(np.mean([((x+y)/4)**2 for x,y in product((-1,1),repeat=2)])/2-1/16)<1e-12
    print('Central split upper bound 1/16. Random maximum',format(avg.max(),'.7f'))
    # Haar O(6) and O(4) projection tests on the indicated spectra.
    size=60000
    for k,spectrum,target in ((3,(1,),1/16),(2,(.5,.5),1/36)):
        Q=np.linalg.qr(rng.normal(size=(size,2*k,len(spectrum))),mode='reduced')[0]
        mass=(Q[:,:k,:]**2).sum(1)@np.array(spectrum)
        obs=np.mean((mass-.5)**2)
        assert abs(obs-target)<.002
        print('Orthogonal group',2*k,'observed %.7f expected %.7f'%(obs,target))
if __name__=='__main__':
    check()
