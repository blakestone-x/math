"""Diagnostic only. Construct the full physical matrices, then integrate each port."""
import json
import numpy as np
from pathlib import Path

P0,Q0=0.31634671137020604,1.5209250684554343
base=Path(__file__).resolve().parent

def panels(cuts):
    for a,b in zip(cuts,cuts[1:]):
        x=np.linspace(a,b,max(2,1+int(np.ceil(2*(b-a)))))
        yield from zip(x,x[1:])

def integrate(states, pieces, order=44):
    n=len(states)
    a,b=np.array(states).T
    v=a[0]
    t,w=np.polynomial.legendre.leggauss(order)
    res=[]
    for l,r,mat in pieces:
        x=(l+r+(r-l)*t)/2
        S=mat(x)
        assert np.max(abs(S-S.swapaxes(1,2)))<3e-14
        assert np.max(abs(S@S.conj().swapaxes(1,2)-np.eye(n)))<3e-14
        # Subtract the same reference step to avoid cancellation at negative x.
        f=np.where(x[:,None]<0,-1/(1+np.exp(-a-b*x[:,None])),1/(1+np.exp(a+b*x[:,None])))
        j=(abs(S)**2*(f[:,:,None]-f[:,None,:])).sum(axis=2)
        res.append((r-l)/2*np.stack([w,w*x])@j)
    I,W=sum(res)
    P,Q=v*I[0],2*v*I[0]+W[0]
    err=max(np.max(abs(I[1:-1])),np.max(abs(W[1:-1])),abs(Q-Q0))
    print(f'{n-2:2d} probes    P {P:.11f}    gain {100*(P/P0-1):.7f}%    max error {err:.1e}')
    assert err<1e-10

def circuit(row):
    v,*vals=map(float,row['state'])
    sts=[(v,.5),*zip(vals[0::2],vals[1::2]),(v,1.)]
    def bands():
        cuts=list(map(float,row['cuts']))
        for l,r,edges in zip(cuts,cuts[1:],row['edges']):
            S=np.eye(len(sts))
            for i,j in edges:
                S[[i,j]]=S[[j,i]]
            for a,b in panels([l,r]):
                yield a,b,lambda x:S[None,:,:]
    integrate(sts,bands())

def bank(row):
    m=row['m']
    n=2*m+2
    v,a,b,d,e=map(float,row['state'])
    states=[(v,.5)]+[(a,b)]*m+[(d,e)]*m+[(v,1.)]
    U=np.eye(n)
    y=np.eye(m)[0]-np.full(m,1/np.sqrt(m))
    U[1:1+m,1:1+m]=U[1+m:-1,1+m:-1]=np.eye(m)-2*np.outer(y,y)/(y@y)
    def mat(x):
        R=np.tile(np.eye(n,dtype=complex),(len(x),1,1))
        J=np.zeros_like(R)
        J[:,0,-1]=J[:,-1,0]=1
        for key in 'swu':
            p,z,g=row[key]
            A=np.prod(x[:,None]-z,axis=1)*g
            B=np.prod(x[:,None]-p,axis=1)
            # Probe row sums are independent of the common phase of each block.
            # Use unrelated trial phases to test this cancellation.
            phase=np.exp(1j*(1+'swu'.index(key))*x)/np.hypot(A,B)
            A,B=phase*A,phase*B
            if key=='s':
                i,j=1+m,-1
                R[:,i,i]=R[:,j,j]=B
                R[:,i,j]=A
                R[:,j,i]=-A
            else:
                for i in ([1] if key=='w' else range(2,m+1)):
                    J[:,i,i]=B
                    J[:,i+m,i+m]=-B
                    J[:,i,i+m]=J[:,i+m,i]=A
        V=U@R
        return V@J@V.swapaxes(1,2)
    roots=[v for key in 'swu' for xs in row[key][:2] for v in xs]
    cuts=sorted(set([-112.,112.,*roots]))
    integrate(states,((l,r,mat) for l,r in panels(cuts)),64)

if __name__=='__main__':
    print('Swaps')
    for row in json.loads((base/'circuits.json').read_text()):
        circuit(row)
    print('Coherent mixers')
    for row in json.loads((base/'banks.json').read_text()):
        bank(row)
