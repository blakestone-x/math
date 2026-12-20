"""Generate and read a synthetic, real-signal, passive 52-pole four-port.

The target approximates the *powers* of the 26-pole Fermi scatterer.
The usual Touchstone engineering phasor uses exp(+j omega t).
"""
import argparse
import csv
import hashlib
from pathlib import Path
import mpmath as mp

if not __debug__:raise RuntimeError("Enable assertions")
mp.mp.dps=82
f0,F=5_000_000_000,10_000_000
a,b,k=map(mp.mpf,('0.0008255901','0.0003079217','0.19672633'))
grid=10**16
M=range(4)
def hz(i):return F*i+mp.sqrt(f0**2+(F*i)**2)
def slope(i):return 2*F/(1+(f0/hz(i))**2)
def side(i):
    r=(hz(i)/f0)**2-1
    A=(2*a*F/f0/r)**2
    B=(2*b*slope(i)/f0/r)**2
    # In t=((f/f0)^2-1)/r use p+i q normalized by r^4.
    p=[1,-2,1,0,0]
    q=[0,r*(A+B),A+B-2*r*A,-2*A+r*A,A]
    roots=mp.polyroots([u+mp.j*v for u,v in zip(p,q)],maxsteps=300,extraprec=80)
    poles=[]
    for z in roots:
        x=mp.sqrt(1+r*z)
        w=x if x.imag<0 else x.conjugate()
        assert w.imag<0
        poles.extend([w,-w.conjugate()])
    def U(f):
        x=mp.mpf(f)/f0
        z=x*x-1
        p=z*z*(z-r)**2
        q=x*x*r*r*(A*(z-r)**2+B*z*z)
        d=mp.fprod(x-u for u in poles)
        assert abs(abs(d)**2/(p*p+q*q)-1)<mp.mpf('1e-55')
        return p/d,q/d
    return U,[f0*z for z in poles]

UL,left=side(2)
UR,right=side(-2)
xi=[mp.exp(-mp.pi*mp.j*(2*j+1)/10) for j in range(5)]
central=[]
for u in xi:
    for sign in (1,-1):
        E=(k*u+sign*mp.sqrt((k*u)**2+400))/2
        central.extend([hz(E),-hz(-E)])
poles=[(p,m) for group,m in [(left,2),(right,2),(central,1)] for p in group]
assert sum(m for _,m in poles)==52 and all(z.imag<0 for z,_ in poles)

def matrix(f):
    E=(mp.mpf(f)**2-f0*f0)/(2*F*f)
    P=E*E-100
    W=k*E
    d=mp.fprod(P-z*W for z in xi)
    r,t=P**5/d,mp.j*W**5/d
    l,u=UL(f)
    m,v=UR(f)
    mid=mp.matrix([[-1,0,0,0],[0,r,t,0],[0,t,r,0],[0,0,0,-1]])
    V=mp.matrix([[l,-u,0,0],[u,l,0,0],[0,0,m,v],[0,0,-v,m]])
    return (V.T*mid*V).conjugate()

def expected(f):
    # Independent direct probabilities from the two high-pass coordinates.
    def X(i):return (mp.mpf(f)**2-hz(i)**2)/(2*f*slope(i))
    def yy(i):
        if X(0)==0 or X(i)==0:return mp.mpf(1)
        u=(a/X(0))**2+(b/X(i))**2
        return u*u/(1+u*u)
    y,z=yy(2),yy(-2)
    w=k*X(0)
    p=X(0)**2-100
    den=p**10+w**10
    t=w**10/den
    d=mp.sqrt(5)
    A=(den+3*p**10+2*p**6*w*w*((1+d)*w*w-(3+d)*p*p))/den
    return (A*y*(1-y),t*y*(1-z),t*y*z,t*(1-y)*(1-z),t*z*(1-y),A*z*(1-z))

def fmt(x):
    v=int(mp.nint(grid*x))
    return ('-' if v<0 else '')+str(abs(v)//grid)+'.'+str(abs(v)%grid).zfill(16)

test=(5_000_000_000,5_000_008_256,5_020_043_091,5_100_999_900)
freqs=set(range(4_800_000_000,5_200_000_001,500_000))
for i in (-10,10):
    center=int(mp.nint(hz(i)))
    freqs.update(center+j for j in range(-4_000_000,4_000_001,20_000))
for i in (-2,0,2):
    center=int(mp.nint(hz(i)))
    freqs.update(center+j for j in range(-20_000,20_001,100))
for f in test:freqs.update(f+j for j in (-25,0,25))
freqs=sorted(freqs)
pairs=[(i,j) for i in M for j in M if i<j]

def write(path):
    with path.open('x',encoding='ascii',newline='\n') as fp:
        print('! Synthetic only. Passive real-signal pulse router. 52 determinant poles.',file=fp)
        print('! exp(+j omega t). Matched 50 ohm ports. Output rows, input columns.',file=fp)
        for i,label in enumerate('LABR',1):print(f'! Port[{i}] = {label}',file=fp)
        print('# Hz S RI R 50',file=fp)
        for f in freqs:
            s=matrix(f)
            prob=expected(f)
            for (i,j),value in zip(pairs,prob):
                assert abs(abs(s[i,j])**2-value)<mp.mpf('1e-50')
            for i in M:
                print(f if i==0 else ' ',*(fmt(v) for j in M for v in (s[i,j].real,s[i,j].imag)),file=fp)

def read(path,library):
    import numpy as np
    values=[x for x in path.read_text().splitlines() if not x.startswith(('!','#'))]
    data=np.fromstring(' '.join(values),sep=' ').reshape(-1,33)
    assert list(data[:,0])==freqs
    V=(data[:,1::2]+1j*data[:,2::2]).reshape(-1,4,4)
    assert np.max(abs(V.transpose(0,2,1)-V))==0
    assert np.max(abs(V@V.conj().transpose(0,2,1)-np.eye(4)))<1e-15
    if library:
        import skrf
        net=skrf.Network(str(path))
        assert np.array_equal(net.f,freqs) and np.all(net.z0==50)
        assert np.max(abs(net.s-V))<1e-15
        print('scikit-rf readback passed',len(net.f))
    print(path.name,len(freqs),'matrices',hashlib.sha256(path.read_bytes()).hexdigest())
    for f,(i,j) in zip(test,[(0,1),(0,1),(0,1),(1,2)]):
        probes=[abs(V[freqs.index(f+h),i,j])**2 for h in (-25,0,25)]
        print(f,'Hz',format(min(probes),".11f"),format(max(probes),".11f"))
    print('maximum column orthogonality error below 1e-15')
    print('peak trace delay upper bound (microseconds)',mp.nstr(sum(m/(-mp.pi*z.imag) for z,m in poles)*1e6,8))

def main():
    p=argparse.ArgumentParser()
    p.add_argument('folder',type=Path)
    p.add_argument('--skrf',action='store_true')
    args=p.parse_args()
    args.folder.mkdir(parents=True,exist_ok=True)
    path=args.folder/'pulse52.s4p'
    write(path)
    with (args.folder/'pulse52.csv').open('x',newline='') as fp:
        out=csv.writer(fp,lineterminator='\n')
        out.writerow(('real_Hz','imag_Hz_upper_half_plane_convention','multiplicity'))
        for z,m in sorted(poles,key=lambda p:(p[0].real,p[0].imag)):
            out.writerow([mp.nstr(z.real,20),mp.nstr(z.imag,20),m])
    read(path,args.skrf)

if __name__=='__main__':main()
