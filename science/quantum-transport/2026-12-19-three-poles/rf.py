"""Export nominal room-temperature RF test targets. These are simulations."""
from pathlib import Path
import csv
import json
import sys
import numpy as np
from replay import sample
from fractions import Fraction
from poles import certify

# Frequency is an illustrative linear RF coordinate, not an electron energy.
CENTER, SCALE = 5e9, 1e8


def matrix(row,x):
    """Use products of stable factors rather than high-degree spectral division."""
    def gate(data):
        p,z,g=data
        if not p:
            return np.ones_like(x),np.zeros_like(x)
        roots=np.roots(np.poly(p)+1j*g*np.poly(z))
        zz=roots.real-1j*abs(roots.imag)
        def branch(sign):
            u=zz[roots.imag*sign>0]
            return np.exp(1j*sign*np.arctan(g))*np.prod(
                (x[:,None]-u.conj())/(x[:,None]-u),axis=1)
        pos,neg=branch(1),branch(-1)
        return (pos-neg)/(2j),(pos+neg)/2
    a,b=gate(row['s'])
    c,d=gate(row['w'])
    zero=np.zeros_like(x)
    # Order H,A,B,C. Equivalent to R J R^T.
    m=np.array([[zero,zero,a,b],[zero,d,b*c,-a*c],
                [a,b*c,-b*b*d,a*b*d],[b,-a*c,a*b*d,-a*a*d]])
    return m.transpose(2,0,1)


def export(row,dest):
    poles=sum(row['root_centers'],[])
    n=len(poles)
    # Baseline across a fixed span, with extra samples on each line.
    grids=[np.linspace(-16,16,1025)]
    for a,b in poles:
        grids.append(a+abs(b)*np.linspace(-3,3,193))
    f=np.unique(np.round(CENTER+SCALE*np.concatenate(grids),3))
    f=f[(f>=CENTER-16*SCALE)&(f<=CENTER+16*SCALE)]
    x=(f-CENTER)/SCALE
    T=sample(x,row,np.zeros(2*n+2),0)
    raw=matrix(row,x)
    assert np.max(abs(abs(raw)**2-T))<2.e-7
    # Conjugated for a positive time-exponential microwave convention.
    S=raw.conj()
    assert np.max(abs(S@S.transpose(0,2,1).conj()-np.eye(4)))<2.e-12
    assert np.max(abs(S-S.transpose(0,2,1)))<1.e-13
    name=dest/f'ideal-{n}-{round(1000*row["v"])}.s4p'
    with name.open('w') as fh:
        print('! Simulated ideal routing, ports 1=H 2=A 3=B 4=C, no data measured',file=fh)
        print('! exp(+i omega t) convention, 5 GHz center, 100 MHz per x',file=fh)
        print('# Hz S RI R 50',file=fh)
        for freq,W in zip(f,S,strict=True):
            for i,line in enumerate(W):
                prefix=f'{freq:.3f}' if i==0 else '  '
                print(prefix,*[f'{a.real:.13e} {a.imag:.13e}' for a in line],file=fh)
    # Read the serialized values back in strict four-row order.
    values=np.loadtxt(name,skiprows=3,usecols=range(-8,0))
    got=(values[:,::2]+1j*values[:,1::2]).reshape(-1,4,4)
    assert np.max(abs(got-S))<1.e-12
    print(n,len(f),'points, max unitarity error',
          np.max(abs(got@got.transpose(0,2,1).conj()-np.eye(4))))
    with (dest/f'features-{n}-{round(1000*row["v"])}.csv').open('w',newline='') as fh:
        w=csv.writer(fh)
        w.writerow(['filter','branch','center_Hz','halfwidth_Hz',
                    'drift_per_coordinate_Hz','pole_center_disk_radius_Hz'])
        for key,group in zip(('s','w'),row['root_centers'],strict=True):
            for a,b in group:
                w.writerow([key,'+' if b>0 else '-',round(CENTER+SCALE*a,4),
                            round(SCALE*abs(b),4),round(SCALE*row["rho"]*abs(b),5),0.1])


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions')
    dest=Path(sys.argv[1])
    dest.mkdir(parents=True,exist_ok=False)
    saved = Path(__file__).with_name("inputs.json").read_text()
    for row in json.loads(saved,parse_float=Fraction,parse_int=Fraction):
        certify(row)
    for row in json.loads(Path(__file__).with_name('inputs.json').read_text()):
        export(row,dest)
