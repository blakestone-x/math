"""Optional Touchstone readback and independent lead-probability formulas."""
import sys
from pathlib import Path
import json
import numpy as np
import skrf


def gate(d,k,x):
    # The eigenphase difference gives the same probability without
    # explicitly building either polynomial or the physical mixers.
    j='swu'.index(k)
    a=np.full(len(x),np.arctan(d['angles'][j]))
    for c,b in d['roots'][j]:
        a-=np.arctan2(b,x-c)
    return np.sin(a)**2


def verify(d,folder):
    m=d['m']
    n=2*m+2
    network=skrf.Network(str(folder/(d['name']+f'.s{n}p')))
    assert np.max(abs(network.z0-50))<1e-10
    x=(network.f-5e9)/1e8
    S=network.s
    T=abs(S)**2
    from screen import tones
    center=5e9+1e8*float(tones[d['name']])
    band=abs(network.f-center)<=2000.1
    assert band.sum()>=5
    print(d['name'],'nominal through band',min(T[band,0,-1]),max(T[band,0,-1]))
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
