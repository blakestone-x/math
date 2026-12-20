"""Independent numerical screening with full four-port matrices on the real axis."""
import numpy as np
from scipy.special import expit, roots_legendre
if not __debug__:raise RuntimeError('Enable assertions')
scale=expit(-8)*expit(8)*.2
c=np.pi**2/3
a,b,k=.0008255901,.0003079217,.19672633

def panels():
    grid=set(range(-120,121))
    for base,radius in [(0,a),(2,b),(-2,b),(10,.1),(-10,.1)]:
        grid.update(base+sign*radius*2.**j for sign in (-1,1) for j in range(-6,12) if radius*2.**j<1)
    for x in [0,-2,2,10,-10]:
        r=1.25 if abs(x)==10 else .25
        grid.update([x-r,x+r])
    return np.array(sorted(grid))

def evaluate(n):
    x,w=roots_legendre(n)
    p=panels()
    h=np.diff(p)/2
    E=((p[1:]-h)[:,None]+h[:,None]*x).ravel()
    gw=(w*h[:,None]).ravel()
    H=E*E-100
    W=k*E
    D=np.prod([H-np.exp(-1j*(2*j+1)*np.pi/10)*W for j in range(5)],axis=0)
    V=np.zeros((len(E),4,4))
    for i,j,r in [(0,1,2),(3,2,-2)]:
        y=(a/E)**2+(b/(E-r))**2
        t=1/np.hypot(1,y)
        V[:,i,i]=V[:,j,j]=t
        V[:,i,j]=-t*y
        V[:,j,i]=t*y
    # Side phases only multiply corresponding rows and columns by unit scalars.
    S=np.zeros(V.shape,dtype=complex)
    S[:,0,0]=S[:,3,3]=-1
    S[:,1,1]=S[:,2,2]=H**5/D
    S[:,1,2]=S[:,2,1]=1j*W**5/D
    S=V.transpose((0,2,1))@S@V
    assert np.max(abs(S@S.conj().transpose((0,2,1))-np.eye(4)))<1e-13
    prob=abs(S)**2
    compact=np.zeros_like(prob)
    for i,j,r in [(0,1,2),(3,2,-2)]:
        val=prob[:,i,j]*((abs(E)<.25)|(abs(E-r)<.25))
        compact[:,i,j]=compact[:,j,i]=val
    sel=abs(abs(E)-10)<1.25
    compact[:,1,2]=compact[:,2,1]=abs(W**5/D)**2*sel
    mats=[]
    for P in (prob,compact):
        # Rates at all four ports. Integrate by differences of occupations.
        B=P*gw[:,None,None]/scale
        for i in range(4):B[:,i,i]=0.
        for i in range(4):B[:,i,i]=-B[:,i,:].sum(1)
        mats.append(B)
    box=np.loadtxt('guide.dat',skiprows=1)[::256,:2]/2**50
    logs=[]
    for X,Y in box:
        m=2+X
        T=np.sqrt(1+(2*Y-4*X-X*X)/c)
        p=(m+E)/T
        q=(-m+E)/T
        occ=np.array([expit(-(E+11)/2),expit(-p),expit(-q),expit(-(E-11)/2)]).T
        g=expit(-p)*expit(p);gg=expit(-q)*expit(q)
        y=g*p/(c*T*T)
        yy=gg*q/(c*T*T)
        J=np.array([[-g/T-m*y,y],[gg/T-m*yy,yy]])
        read=[]
        for B in mats:
            ix=np.einsum('ijk,ik->ij',B,occ)
            parts=B[:,1,1:3].T[:,None,:]*J
            A=[]
            for sign in [1,-1]:
                part=parts[0]+sign*parts[1]
                A.append([-part.sum(1),(part*E).sum(1)])
            A=np.array(A)
            read.append(np.r_[[-ix[:,1].sum(),ix[:,1]@E,-scale*ix[:,0].sum()],A.ravel()])
        logs.append(read)
    z=np.array(logs)
    diff=abs(z[:,0]-z[:,1]).max(0)
    print('nodes',len(E),'max discrepancies',' '.join('%.4g'%v for v in diff))
    assert (diff<np.array([1.9e-6,1.1e-6,1.1e-10,.00032,.00032,.00032,.00032,.00032,.00032,.00032,.00032])).all()
    return z

coarse=evaluate(24)
fine=evaluate(48)
assert np.max(abs(coarse-fine))<2e-10
print("128 phases, two quadrature orders passed")
