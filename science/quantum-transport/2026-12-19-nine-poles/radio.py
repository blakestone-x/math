"""Generate and independently parse synthetic HABC Touchstone 1.x files.

Standard Python only. Add --skrf for a second readback with scikit-rf.
"""
import argparse
import hashlib
import json
from fractions import Fraction as F
from pathlib import Path
import certify as c

if not __debug__:
    raise RuntimeError("Run with assertion checking enabled")

HERE = Path(__file__).resolve().parent
ORIGIN = 5_000_000_000
UNIT = 100_000_000
TEST = 5_050_000_000
DIGITS = 16
GRID = 10**DIGITS
INDEX = range(4)
BAND = [TEST+i for i in (-1000,-500,0,500,1000)]
FREQUENCIES = sorted(set(range(4_200_000_000,6_600_000_001,2_500_000)) | set(BAND))


def evaluator(cfg):
    """Gaussian-integer product, common denominator for each real frequency."""
    base = c.background(cfg)
    scale = cfg['scale']
    stages = []
    for a,b,u in zip(cfg['center'], cfg['width'], c.rows(cfg['vector'])):
        n = sum(c.norm(z) for z in u)
        assert b>0 and n>0
        stages.append((a,b,u,n))

    def evaluate(hz):
        den,m = base
        for a,b,u,n in stages:
            v = ((hz-ORIGIN)*scale-UNIT*a, UNIT*b)
            h = (n*v[0], n*v[1])
            projection = [c.inner(u,col) for col in zip(*m)]
            correction = [c.mul((0,-2*v[1]),z) for z in projection]
            m = [[c.add(c.mul(h,m[i][j]), c.mul(u[i],correction[j]))
                  for j in INDEX] for i in INDEX]
            den = c.mul(den,h)
        # Conjugate the full amplitude for engineering +j omega t.
        return [[c.mul(c.star(z),den) for z in row] for row in m], c.norm(den)
    return evaluate


def integer_round(p,q):
    return (2*p*GRID+q)//(2*q)


def decimal_string(x):
    return ('-' if x<0 else '') + str(abs(x)//GRID) + '.' + str(abs(x)%GRID).zfill(DIGITS)


def textfile(path,n,records):
    with path.open('x',encoding='ascii',newline='\n') as fp:
        print('! Synthetic target only. No measurements. Degree',n,file=fp)
        print('! Engineering exp(+j omega t), 50 ohms, frequency = 5 GHz + 100 MHz x.',file=fp)
        print('! Output rows and input columns in order H A B C.',file=fp)
        for i,label in enumerate('HABC',1):
            print(f'! Port[{i}] = {label}',file=fp)
        print('# Hz S RI R 50',file=fp)
        for freq,(m,den) in records.items():
            for i,row in enumerate(m):
                fields = [decimal_string(integer_round(p,den)) for z in row for p in z]
                print(str(freq) if i==0 else ' ',*fields,file=fp)


def parse(path):
    lines = [s.split() for s in path.read_text(encoding='ascii').splitlines()
             if s.strip() and not s.startswith('!')]
    assert lines.pop(0)==['#','Hz','S','RI','R','50']
    assert len(lines)==4*len(FREQUENCIES)
    for k in range(0,len(lines),4):
        block = lines[k:k+4]
        freq = int(block[0].pop(0))
        matrix = []
        for line in block:
            assert len(line)==8
            cells = [F(value)*GRID for value in line]
            assert all(t.denominator==1 for t in cells)
            matrix.append([(int(x),int(y)) for x,y in zip(cells[::2],cells[1::2])])
        yield freq,matrix


def check(path,cfg,records):
    prob = c.build(cfg)
    maxdef = 0
    for expected,(freq,r) in zip(FREQUENCIES,parse(path)):
        assert expected==freq
        m,den = records[freq]
        assert den>0
        for i in INDEX:
            for j in INDEX:
                for a,b in zip(m[i][j],r[i][j]):
                    assert 2*abs(GRID*a-den*b)<=den
                re,im = c.inner(r[i],r[j])
                defect = abs(re-int(i==j)*GRID**2)+abs(im)
                maxdef = max(maxdef,defect)
        # Cross-check squared amplitudes against the certificate evaluator.
        k = F(c.H*(freq-ORIGIN),UNIT)
        values = prob(k.numerator if k.denominator==1 else k)
        for i in range(3):
            for j in INDEX:
                if j!=i:
                    idx = 3*i+j-int(j>i)
                    assert c.norm(m[i][j])*values[-1]==den**2*values[idx]
        if freq==TEST:
            forward = F(c.norm(m[3][1]),den**2)
            reverse = F(c.norm(m[1][3]),den**2)
    assert maxdef*10**15<GRID**2
    derivative = 4*sum(F(cfg['scale'],q) for q in cfg['width'])
    variation = derivative*F(1000,UNIT)
    lo = F('.99')*(forward-variation)-F('.001')
    hi = reverse+variation+F('.001')
    assert lo>F('.875') and hi<F('.007')
    print(path.name,'frequencies',len(records),'sha256',hashlib.sha256(path.read_bytes()).hexdigest())
    print('  x=.5 A->C %.10f C->A %.10f, row Gram error < 1e-15'%(float(forward),float(reverse)))
    print('  band + 1%% return + .001 error, readings A->C > %.6f C->A < %.6f'%(
            (lo*10**6//1)/10**6,(-(-hi*10**6//1))/10**6))


def library_readback(path,records):
    import numpy as np
    import skrf
    network = skrf.Network(str(path))
    assert list(network.port_names)==list('HABC')
    assert np.array_equal(network.f,np.array(FREQUENCIES,dtype=float))
    assert np.max(abs(network.z0-50))<1e-12
    ideal = np.array([[[complex(float(F(x,den)),float(F(y,den))) for x,y in line]
                       for line in m] for m,den in records.values()])
    assert np.max(abs(network.s-ideal))<3e-16
    assert np.max(abs(network.s@network.s.conj().swapaxes(1,2)-np.eye(4)))<2e-15
    print('  scikit-rf',skrf.__version__,'complex readback and port order verified')


if __name__=='__main__':
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument('folder',type=Path)
    cli.add_argument('--read-only',action='store_true')
    cli.add_argument('--skrf',action='store_true')
    args = cli.parse_args()
    assert len(FREQUENCIES)==965
    if not args.read_only:
        args.folder.mkdir(parents=True,exist_ok=True)
        if any(args.folder.glob('degree*.s4p')):
            raise FileExistsError('Use an empty output folder or --read-only')
    for n in [9,11,13]:
        cfg = json.loads((HERE/f'degree{n}.json').read_text())
        assert len(cfg['width'])==len(cfg['center'])==len(cfg['vector'])==n
        path = args.folder/f'degree{n}.s4p'
        response = evaluator(cfg)
        records = {f:response(f) for f in FREQUENCIES}
        if not args.read_only:
            textfile(path,n,records)
        check(path,cfg,records)
        if args.skrf:
            library_readback(path,records)
