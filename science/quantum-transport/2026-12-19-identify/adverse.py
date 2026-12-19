"""Diagnostic tests using actual complex eight-mode matrices, including narrow poles."""
import numpy as np
from scipy.special import expit,roots_legendre
from scipy.optimize import root
from grid import R,X,F,target
from assess import assess,simulate
nodes=np.array(X,float)
v=1.538
p=.005
s=1-p
def matrix(x,idx,tau=0,alpha=None):
    x=np.atleast_1d(x)
    g=7.283
    a=np.array([6.11580700552,1.54849105756,.75069696209])
    b=np.array([3.92228916736,-1.74690373349,.37370079779])
    d=x[:,None]-a
    den=np.sqrt(1+g*g)*np.prod(d+1j*abs(b),axis=1)
    r=(1+1j*g)*np.prod(d-1j*b,axis=1)
    m=1j*r.imag/den
    n=r.real/den
    L=np.repeat(np.eye(8,dtype=complex)[None,:,:],len(x),axis=0)
    L[:,2,2]=m;L[:,3,3]=m
    L[:,2,3]=n;L[:,3,2]=n
    h=np.ones(len(x),complex)
    if tau:
        D=nodes[None,:]-x[:,None]
        active=np.all(D!=0,axis=1)
        G=1+tau*np.sum(1/D[active],axis=1)
        h[active]=(G-1j)/(G+1j)
    if alpha is None:
        A=(1+h*h)/2
        B=(1-h*h)/(2j)
        if idx==2:A,B=B,A
    else:
        assert not tau
        A=np.sqrt((p-alpha)/p)*h
        B=np.sqrt(alpha/p)*h
    S=np.zeros_like(L)
    j=np.arange(4)
    S[:,j,j]=np.sqrt(p)*A[:,None]*[1,-1,-1,1]
    S[:,j,j^2]=np.sqrt(s)*h[:,None]
    S[:,j,j+4]=np.sqrt(p)*B[:,None]
    S[:,j+4,j]=np.sqrt(p)*B[:,None]
    S[:,4:,4:]=-S[:,:4,:4]
    S=L@S@L.transpose(0,2,1)
    assert np.max(abs(S@S.conj().transpose(0,2,1)-np.eye(8)))<1e-12
    assert np.max(abs(S-S.transpose(0,2,1)))<1e-12
    assert np.max(abs(np.linalg.det(S)-h**8*(m*m-n*n)**2))<2e-12
    return S

def evaluate(idx,tau,order,alpha=None):
    # Add binary panels down to tau/4 on both sides of each known sampling coordinate.
    cuts=np.unique(np.r_[np.arange(-100,101,5),np.arange(-25,26),np.arange(0,3,.25)])
    if tau:
        sizes=tau*2.**np.arange(-2,1+int(-np.log2(tau)))
        cuts=np.unique(np.r_[cuts,nodes,(nodes[:,None]+sizes).ravel(),(nodes[:,None]-sizes).ravel()])
    t,w=roots_legendre(order)
    x=((cuts[:-1,None]+cuts[1:,None]+t*np.diff(cuts)[:,None])/2).ravel()
    w=(w*np.diff(cuts)[:,None]/2).ravel()
    E=x+2*v
    S=matrix(x,idx,tau,alpha)
    T=abs(S)**2
    def power(y):
        mu=np.r_[0,y[:2],[v]*5]
        te=np.r_[2,y[2:],[1]*5]
        f=expit((mu-E[:,None])/te)
        j=np.einsum('kij,kij->ki',T,f[:,:,None]-f[:,None,:])
        I=w@j
        J=(w*E)@j
        for a,b in [(0,2),(1,2),(1,3)]:
            q=.025*(te[a]-te[b])
            J[a]+=q;J[b]-=q
        assert max(abs(sum(I)),abs(sum(J)))<1e-10
        return np.r_[v*I[0],J[0]],np.r_[I[1:3],J[1:3]]
    z=root(lambda y:power(y)[1],[1.66,-.1,1.16,1.88],tol=1e-12).x
    P,res=power(z)
    assert max(abs(res))<1e-11
    return P

def run():
    print("Synthetic screens and deliberate failures")
    for idx in (2,3):
        for mode in ("point","symmetric"):
            assert assess(iter(simulate(idx)),mode)==[idx]
            rows=list(simulate(idx))
            rows[3][-1]=".001"
            assert not assess(iter(rows),mode)
        a=matrix(nodes,idx)
        assert np.max(abs(abs(a[:,0,2])**2-np.array(R,float)))<1e-12
        assert np.max(abs(a-matrix(nodes,idx,1.e-5)))==0
    print("Both fixtures pass, enlarged errors are inconclusive, spot matrices match exactly.")
    k=F(".713")
    u=abs(target(k)[0]-target(k-F(".0001"))[0])
    assert u>F(".0002")
    print("10 kHz common-center shift, absolute HB change %.10f"%float(u))
    cases=[(2,0,None),(3,0,None),(2,0,.004714),(2,1e-5,None),(3,1e-5,None)]
    print("observed row, narrow scale, fixed absorption override, output, hot heat")
    for idx,tau,a in cases:
        r=evaluate(idx,tau,12,a)
        u=evaluate(idx,tau,20,a)
        assert max(abs(u-r))<2e-9
        print(idx,tau,a,"%.9f %.9f"%tuple(u))
        assert u[1]<1.52092
        assert (u[0]>.31634672)==(((idx==3)!=bool(tau)) or a is not None)
if __name__=='__main__':run()
