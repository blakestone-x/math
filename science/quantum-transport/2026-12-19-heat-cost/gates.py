"""Numerical replay of the product proof. NumPy and SciPy, no interval claims."""
from pathlib import Path
from functools import lru_cache
import numpy as np
from scipy.special import expit,roots_legendre

root=Path(__file__).resolve().parent.parent/'2026-12-19-local'/'root.txt'
v,a,b,d,e,A,B,C,D,L,z,t=map(float,root.read_text().split())
x0=np.array([(C-v*(1-2*L))/(-L-D),(d-v)/(.5-e),-A/B,(v-a)/(b-1),
             z,(a-d)/(e-b),(A-C)/(D-B),t])
move=[0,2,4,6,7]
Qstar=1.5209250684554343
P0=.37038077406153094


@lru_cache(None)
def factor(j,T):
    pi=np.pi
    def H(u):
        return (.5*j*u**2+2*((u+1)*np.log1p(u)-u))/pi**2
    idx=np.arange(1,1+int(H(T)))
    l,u=np.zeros(len(idx)),np.full(len(idx),float(T))
    for _ in range(66):
        m=(l+u)/2
        l,u=np.where(H(m)<idx,m,l),np.where(H(m)>=idx,m,u)
    pad=int(np.ceil((j*T+2*np.log1p(T))/pi**2+2))
    al=np.r_[np.exp(m-T),np.ones(pad)]
    goals=(np.arange(len(al)+1)+.5)*pi
    l,u=np.zeros_like(goals),np.full_like(goals,pi/2)
    for _ in range(90):
        th=(l+u)/2
        phase=2*(th+np.arctan(np.tan(th[:,None])/al).sum(axis=1))
        l,u=np.where(phase<goals,th,l),np.where(phase>=goals,th,u)
    assert np.max(abs(phase-goals)) < 1.e-8
    p=np.exp(-1j*th)
    return al,np.r_[p,-np.conj(p)]


def rotation(x,ends,j,logloss):
    al,poles=factor(j,logloss/j)
    l,r=ends
    scale=2/(r-l)
    q=(x-l)*scale-1
    # Remove common factors (q^2+1) and normalize each gate separately.
    y=(q*q-1)/(q*q+1)
    u,f=q*q,np.ones_like(q)
    for alpha in al:
        u,f=u*(y+alpha),f*(alpha-y)
        scale2=np.hypot(u,f)
        u,f=u/scale2,f/scale2
    phase=np.zeros_like(q)
    for p in poles:
        phase+=np.arctan2(-p.imag,q-p.real)
    return u+1j*f,np.exp(-1j*phase),len(poles),scale*sum(2/(-poles.imag))


def grid(points,n,logloss):
    y,wt=roots_legendre(n)
    mids=(points[1:]+points[:-1])/2
    edges=[]
    for k,x in enumerate(points):
        w=logloss if k in (4,7) else logloss/2
        for sign,lim in [(-1,x-(-90 if k==0 else mids[k-1])),
                         (1,(90 if k==7 else mids[k])-x)]:
            for u in np.arange(-w-3,np.log(lim),.68):
                edges.append(x+sign*np.exp(u))
        edges.append(x)
    g=np.sort(np.r_[-90,edges,mids,90])
    return ((g[:-1,None]+g[1:,None]+np.diff(g)[:,None]*y)/2).ravel(),(np.diff(g)[:,None]*wt/2).ravel()


def spectra(x,cuts,logloss,check=False):
    (r,h,k,m),(p,g,l,n),(u,f,i,o),(w,a3,b3,c3)=[
        rotation(x,cuts[ab],j,logloss) for ab,j in
        [([4,7],1),([0,1],2),([2,3],2),([5,6],2)]]
    j1=p
    j2=u*r*w
    s=r.real**2
    first=j1.real**2
    second=j2.real**2
    # J_CC=-g Im(j1), J_BB=-f h a3 Im(j2).
    leakage=s*(1-s)*abs(g*j1.imag-f*h*a3*j2.imag)**2
    entries=[s*first,(1-s)*first,(1-s)*second,s*second,leakage]
    if check:
        # Direct congruence, order H,A,B,C
        V=np.zeros((len(x),4,4),complex)
        J=np.zeros_like(V)
        V[:,0,0]=V[:,1,1]=1
        V[:,2,2],V[:,3,3]=-h*r.imag,h*r.imag
        V[:,2,3]=V[:,3,2]=h*r.real
        for z,t,rot,phase in [(0,3,j1,g),(1,2,j2,f*h*a3)]:
            J[:,z,z],J[:,t,t]=phase*rot.imag,-phase*rot.imag
            J[:,t,z]=J[:,z,t]=phase*rot.real
        S=V@J@V.transpose(0,2,1)
        assert abs(S@S.conj().transpose(0,2,1)-np.eye(4)).max()<3e-13
        assert abs(S-S.transpose(0,2,1)).max()<1e-13
        for (z,t),target in zip([(0,2),(0,3),(1,2),(1,3),(2,3)],entries):
            assert abs(abs(S[:,z,t])**2-target).max()<1e-13
    return entries,3*k+l+i+b3,3*m+n+o+c3


def moments(cuts,logloss,n,check=False):
    x,wt=grid(cuts,n,logloss)
    (hb,hc,ab,ac,bc),count,bound=spectra(x,cuts,logloss,check)
    # Subtract the same step before forming differences on the negative tail.
    def F(t):
        return np.where(x<0,-expit(t),expit(-t))
    H,U,W,C=map(F,[v+x/2,a+b*x,d+e*x,v+x])
    hot=hb*(H-W)+hc*(H-C)
    ja=ab*(U-W)+ac*(U-C)
    jb=ab*(W-U)+bc*(W-C)+hb*(W-H)
    res=np.array([ja,x*ja,jb,x*jb,(x+2*v)*hot])@wt
    res[4]-=Qstar
    return res,v*(hot@wt),count,bound


def jac():
    arr=[]
    for k in move:
        x=x0[k]
        h,u,w,c=expit(-np.array([v+x/2,a+b*x,d+e*x,v+x]))
        j,p,r={0:(0,w-h,h-w),2:(u-c,0,0),4:(u-c,w-h,c-w),
               6:(u-w,w-u,0),7:(c-u,h-w,w-c)}[k]
        arr.append([j,x*j,p,x*p,(x+2*v)*r])
    return np.array(arr).T


if __name__=='__main__':
    assert __debug__
    print('L poles power loss loss/xi D_bound*xi largest_shift check_residual')
    for y in (16,18,20,22,24):
        cuts=x0.copy()
        for i in range(9):
            res,P,deg,bound=moments(cuts,y,20)
            if max(abs(res))<3e-15: break
            cuts[move]-=np.linalg.solve(jac(),res)
        err,p,_,_=moments(cuts,y,33,True)
        loss=P0-p
        print(y,deg,format(p,'.14f'),format(loss,'.5g'),format(loss*np.exp(y),'.6g'),
              format(bound*np.exp(-y),'.6g'),format(max(abs(cuts-x0)),'.4g'),
              format(max(abs(err)),'.4g'),flush=True)
        assert loss>0 and abs(P-p)<1.e-13 and max(abs(err))<2.e-13
