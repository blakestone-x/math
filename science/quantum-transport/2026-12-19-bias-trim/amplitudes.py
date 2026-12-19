"""Numerical scattering matrices for simulation and Touchstone export."""
import numpy as np
import json
from pathlib import Path


def data():
    return json.loads(Path(__file__).with_name("inputs.json").read_text())


def unit(d):
    m=d['m']
    y=np.eye(m)[0]-np.ones(m)/np.sqrt(m)
    return np.eye(m)-2*np.outer(y,y)/(y@y)


def rotate(U,angle,i,j):
    V=U.copy()
    a,b=np.cos(angle),np.sin(angle)
    V[i],V[j]=a*U[i]+b*U[j],-b*U[i]+a*U[j]
    return V


def coefficients(d,k,x,draw=None):
    def error():
        return 0 if draw is None else draw.choice([-1.,1.])
    g=d['angles']['swu'.index(k)]
    roots=np.array(d['roots']['swu'.index(k)],float)
    # Prepare phase-difference eigenchannels using the specified complex roots.
    a=(1+1j*g)/np.hypot(1,g)
    vals=[]
    for sign,v in [(1,a),(-1,a.conjugate())]:
        c=v*np.exp(1j*d['phase']*error())*np.ones(len(x))
        for A,B in roots:
            if B*sign>0:
                center=A+abs(B)*d['rho']*error()
                width=abs(B)*(1+d['rho']*error())
                c*=(x-center-1j*width)/(x-center+1j*width)
        vals.append(c)
    return (vals[0]-vals[1])/(2j),(vals[0]+vals[1])/2


def network(d,x,draw=None):
    m=d['m']
    n=2*m+2
    U=np.eye(n)
    for i in (1,1+m):
        V=unit(d)
        if draw is not None:
            j,k=draw.choice(m,2,replace=False)
            V=rotate(V,d['mix']*draw.choice([-1.,1.]),j,k)
        U[i:i+m,i:i+m]=V
    R=np.tile(np.eye(n,dtype=complex),(len(x),1,1))
    J=np.zeros_like(R)
    J[:,0,-1]=J[:,-1,0]=1
    i,j=1+m,-1
    a,b=coefficients(d,'s',x,draw)
    R[:,i,i]=R[:,j,j]=b
    R[:,i,j]=a
    R[:,j,i]=-a
    for i in range(1,1+m):
        a,b=coefficients(d,'w' if i==1 else 'u',x,draw)
        J[:,i,i]=b
        J[:,i+m,i+m]=-b
        J[:,i,i+m]=J[:,i+m,i]=a
    V=U@R
    S=V@J@V.swapaxes(1,2)
    assert np.max(abs(S-S.swapaxes(1,2)))<2e-12
    assert np.max(abs(S@S.conj().swapaxes(1,2)-np.eye(n)))<2e-12
    return S
