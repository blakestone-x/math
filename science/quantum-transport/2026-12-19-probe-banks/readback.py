"""Optional Touchstone readback and independent lead-probability formulas."""
import sys
from pathlib import Path
import json
import numpy as np
import skrf


def gate(d,k,x):
    p,z,g=d[k]
    a=np.prod(x[:,None]-z,axis=1)*g
    b=np.prod(x[:,None]-p,axis=1)
    return a*a/(a*a+b*b)


def verify(d,folder):
    m=d['m']
    n=2*m+2
    network=skrf.Network(str(folder/(d['name']+f'.s{n}p')))
    assert np.max(abs(network.z0-50))<1e-10
    x=(network.f-5e9)/1e8
    S=network.s
    T=abs(S)**2
    s,w,u=(gate(d,k,x) for k in 'swu')
    targets=[(T[:,0,1:1+m],0),(T[:,0,m+1:-1],s[:,None]/m),
             (T[:,0,-1],1-s),(T[:,-1,1:1+m],(s*w)[:,None]/m),
             (T[:,-1,m+1:-1],(s*(1-s)*(1-w))[:,None]/m),
             (T[:,1:1+m,1+m:-1].sum(2),((1-s)*w+(m-1)*u)[:,None]/m)]
    e=max(np.max(abs(a-b)) for a,b in targets)
    g=np.max(abs(S@S.conj().swapaxes(1,2)-np.eye(n)))
    assert e<1e-10 and g<1e-10 and np.max(abs(S-S.swapaxes(1,2)))<1e-10
    print(d['name'],len(x),'maximum probability error',e,'maximum unitarity error',g)


if __name__=='__main__':
    for d in json.loads(Path(__file__).with_name('inputs.json').read_text()):
        verify(d,Path(sys.argv[1]))
