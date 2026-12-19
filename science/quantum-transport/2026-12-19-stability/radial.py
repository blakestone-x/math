from fractions import Fraction as F
from pathlib import Path
from math import prod, factorial
import json,subprocess,os
from tempfile import TemporaryDirectory
if not __debug__:raise RuntimeError('Keep assertions enabled')
root=Path(os.environ.get('TRANSPORT_ROOT',Path(__file__).resolve().parent.parent))
Z=4096
G=10**9
X=50
def validate(d):
    assert d['sigma']<=F('.01') and d['extra']<=F('.00001')
    assert d['phase']==d['rho']<=F('.01')
    # Each factor's deterministic half-phase budget, in units of rho
    assert F('1.415')**2>2 and F('1.208')+F('.01')/(1-F('.01415'))<F('1.22')
    def gate(name):
        p,z,g=d[name]
        assert len(p)==len(z)<=4
        if not g:
            assert not p
            return F(1)
        a=g*prod(64-abs(j) for j in z)
        b=prod(64+abs(j) for j in p)
        assert a>0 and max(map(abs,z))<64
        return a*a/(a*a+b*b)
    assert gate('s')>F('.89') and gate('w')>F('.46')
    a,b,c,e=[-t for t in d['center']]
    A,B,C,E=d['radius']
    assert all(t>0 for t in d['radius'])
    assert 0<a-A<a+A<c-C<c+C<2
    assert F('.524')<e-E<e+E<F('.54') and F('.84')<b-B<b+B<F('.9')
    assert 1/(e-E)-1/(b+B)<F('.8') and (b+B)**2<3*(e-E)**2
    assert e-E-(c+C)/64>F('.49') and b+B-e+E+(c+C-a+A)/64<F('.38')
def up(t):return -(-t//1)
def row(idx):
    data=lambda p:json.loads((root/p).read_text(),parse_float=F,parse_int=F)
    return data('2026-12-19-three-poles/inputs.json')[idx] if idx<6 else data('2026-12-19-two-poles/pair.json')
def grid():
    S=10**22
    a=val=F(1)
    for i in range(1,8):
        a*=-F(1,Z*i)
        val+=a
    z=int(val*S)
    assert val-a<F(z+1,S)
    l=h=S
    for j in range(40*Z+1):
        p=G*l//(S+l)
        assert (p+2)*(S+h)>=G*h
        yield p
        l=l*z//S;h=up(F(h*(z+1),S))
    assert p==0
def payload():
    # Upper bound both tails after normalization
    h=F('.26')
    low=sum((64*h)**j/factorial(j) for j in range(45))
    assert 2*F('.18')*(65**2/h+130/h**2+2/h**3)<F('.0005')*low
    yield ' '.join(map(str,grid()))
    for idx in range(7):
        d=row(idx)
        validate(d)
        c=d['center'];r=d['radius']
        for j in range(-64*X,64*X):
            x=F(j,X);y=F(j+1,X)
            def bound(gate):
                poles,zeros,g=d[gate]
                if not g:return F(1),F(1)
                p=P=g;q=Q=F(1)
                for z in zeros:
                    p*=max(0,x-z,z-y)
                    P*=max(abs(x-z),abs(y-z))
                for t in poles:
                    q*=max(0,x-t,t-y)
                    Q*=max(abs(x-t),abs(y-t))
                eps=(1+F('1.22')*len(poles))*d['rho']
                return max(F(0),p*p/(p*p+Q*Q)-eps),min(F(1),P*P/(P*P+q*q)+eps)
            sl,_=bound('s');wl,wh=bound('w')
            Ea=max(0,int((sl*wl-F('.001'))*G))
            Eb=max(0,int((sl-F('.001'))*G))
            W=min(G,up(((1-sl)*wh+F('.001'))*G))
            means=[]
            for k in (0,2):
                a=-c[k];b=-c[k+1]
                m=min(t*v for t in (x,y) for v in (b-r[k+1],b+r[k+1]))
                n=max(t*v for t in (x,y) for v in (b-r[k+1],b+r[k+1]))
                means.extend([int((Z*(a-r[k]+m))//1),up(Z*(a+r[k]+n))])
            yield ' '.join(map(str,[j,Ea,Eb,W,*means]))
if __name__=='__main__':
    print('Preparing outward tables.',flush=True)
    data='\n'.join(payload())+'\n'
    with TemporaryDirectory() as folder:
        out=Path(folder)/'run'
        subprocess.run(['g++','-std=c++17','-O3','-Wall','-Wextra','-fsanitize=undefined','-fno-sanitize-recover=all',str(Path(__file__).with_name('radial.cpp')),'-o',str(out)],check=True)
        subprocess.run([str(out)],input=data,text=True,check=True)
