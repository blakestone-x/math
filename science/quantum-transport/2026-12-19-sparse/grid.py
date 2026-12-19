import numpy as np

rng=np.random.default_rng(124928)
eye=np.eye
swap=eye(2)[::-1]
R=(eye(2)-swap)/2
def W(q):
    return eye(2)+((1+1j*q)/(1-1j*q)-1)*R

def orientation(qs):
    m=1+len(qs)
    v=eye(m)[0]
    for j,q in enumerate(qs,1):
        c,s=(1-q*q)/(1+q*q),2*q/(1+q*q)
        v[0],v[j]=c*v[0]-s*v[j],s*v[0]+c*v[j]
    return v

def selector(a,b,q,ql,edge):
    m=len(a)
    w=(np.sqrt(3)-np.sqrt(2))*q
    y=2*w/(1+w*w)
    z=(1+1j*y)/(1-1j*y)
    r=(1-3*y*y)/(1+y*y)
    s=2*np.sqrt(2)*y*(1-w*w)/((1+y*y)*(1+w*w))
    U=W(ql)
    D=np.kron(eye(2),np.kron(a,b)[:,None])
    A=eye(m*m)+(z-1)*np.kron(np.outer(a,a),eye(m))+(z.conjugate()-1)*np.kron(eye(m),np.outer(b,b))
    S=np.block([[-r*(U@U.T),s*U@D.T],[s*D@U.T,np.kron(eye(2),A)]])
    n=2*m*m
    for first in (0,1):
        for k in range(first,n,2):
            idx=[k+2,2+(k+1)%n]
            T=W(edge[k])
            S[idx]=T@S[idx]
            S[:,idx]=S[:,idx]@T.T
    return S

for m in (2,4,7,12):
    n=2*m*m
    error=0
    for i in range(3):
        S=selector(orientation(rng.random(m-1)),orientation(rng.random(m-1)),rng.random(),rng.random(),rng.random(n))
        error=max(error,np.max(np.abs(S-S.T)),np.max(np.abs(S@S.conj().T-eye(n+2))))
    assert error<1e-13
    dg=np.max(np.sum(np.abs(S[2:,2:])>0,axis=1))
    assert dg<=16*(2*m-1)
    print(m,dg,16*(2*m-1),error)
    i,j=m-1,1
    S=selector(eye(m)[i],eye(m)[j],1,0,np.zeros(n))
    T=eye(n+2)
    k=2+i*m+j
    T[[0,k,1,k+m*m]]=T[[k,0,k+m*m,1]]
    assert np.max(abs(abs(S)-T))<1e-13
    edge=np.zeros(n)
    edge[::2]=1
    S=selector(eye(m)[0],eye(m)[0],0,1,edge)
    T=eye(n+2)
    T=np.kron(eye(n//2+1),swap)
    assert np.max(abs(abs(S)-T))<1e-13
