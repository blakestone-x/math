"""Independent lower certificates. Standard Python 3.9+ only."""
if not __debug__: raise RuntimeError("Verification requires assertions")
from fractions import Fraction as Q
from math import comb, lcm
from pathlib import Path
import json, sys

# Mesh, Hermite data, control values, outward rounding scales
Z, H = 10**12, 10**20
A = 3*Z*H
ROUND = 10**24
ORDER = 7
def up(p,q):
    return -(-p//q)

def convolve(p,q):
    out=[0]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
        for j,y in enumerate(q):
            out[i+j]+=x*y
    return out

def weighted(b):
    return [x*comb(len(b)-1,i) for i,x in enumerate(b)]

# Integrate a Bernstein square exactly on [0,1].
def square_int(b):
    p=weighted(b)
    n=2*len(b)-2
    return sum(Q(x,(n+1)*comb(n,i)) for i,x in enumerate(convolve(p,p)))

def derivative(b):
    return [(len(b)-1)*(y-x) for x,y in zip(b,b[1:])]

def panel(mesh, rows, radii, i):
    dz=mesh[i+1]-mesh[i]
    width=Q(dz,Z)
    energy=Q(0)
    numer=[0]*7
    for row,k2 in zip(rows,radii):
        y,u,w,v=row[2*i:2*i+4]
        b=[3*Z*y,3*Z*y+dz*u,3*Z*w-dz*v,3*Z*w]
        first=derivative(b)
        energy+=k2*width*square_int(b)+2*square_int(first)/width+square_int(derivative(first))/(k2*width**3)
        p=weighted(b)
        numer=[x+y for x,y in zip(numer,convolve(p,p))]
    # 60 is a common denominator for the sextic Bernstein coefficients.
    return 2*energy/A**2, [x*(60//comb(6,j)) for j,x in enumerate(numer)]

def halves(b):
    left,right=[],[]
    while b:
        left.append(b[0]<<(6-len(left)))
        right.append(b[-1]<<(6-len(right)))
        b=[x+y for x,y in zip(b,b[1:])]
    return left,right[::-1]  # both scaled by 64

# Precompute integer weights integrating binomial-weighted controls.
def rule(d):
    den=[(d+1)*comb(d,i) for i in range(d+1)]
    common=lcm(*den)
    return common,[common//x for x in den]
RULES=[rule(6*j) for j in range(ORDER+1)]

def reciprocal(b,scale):
    """Upper bound ROUND * integral(scale / polynomial with controls b)."""
    lo,hi=min(b),max(b)
    mid=lo+hi
    if lo<=0 or 64*(hi-lo)>mid:
        left,right=halves(b)
        return up(reciprocal(left,64*scale)+reciprocal(right,64*scale),2)
    # 1/P = (2/mid) sum_j (1-2P/mid)^j. Bound the remaining tail uniformly.
    z=weighted([mid-2*x for x in b])
    p=[1]
    result=0
    for j,(common,weights) in enumerate(RULES):
        moment=sum(v*w for v,w in zip(p,weights))
        result+=up(2*scale*ROUND*moment,mid**(j+1)*common)
        if j<ORDER:
            p=convolve(p,z)
    return result+up(2*scale*ROUND,mid*63*64**ORDER)

def check(path,dim,B):
    mesh,ks,_,rows=json.loads(path.read_text())
    assert mesh[0]==0 and 2*mesh[-1]==Z and all(x<y for x,y in zip(mesh,mesh[1:]))
    assert len(ks)==len(rows)>0
    assert all(len(r)==2*len(mesh) and r[0]==r[1]==r[-1]==0 for r in rows)
    vec=[[k] for k in ks] if dim==2 else ks
    assert all(1<=len(k)<=dim-1 for k in vec)
    assert all(type(x) is int for row in [mesh]+rows+vec for x in row)
    radii=[sum(t*t for t in k) for k in vec]
    assert min(radii)>0
    panels=[panel(mesh,rows,radii,i) for i in range(len(mesh)-1)]
    total=sum(v for v,_ in panels)
    assert total>0
    e=up(ROUND*total.numerator,total.denominator)
    # Squared rescaling B^2 ROUND/(2e) gives gradient cost at most B^2.
    scale=2*e*60*A*A
    resistance=0
    for i,(_,p) in enumerate(panels):
        b=[scale+B*B*ROUND*x for x in p]
        resistance+=2*(mesh[i+1]-mesh[i])*reciprocal(b,scale)
    return e,resistance,10**6*Z*ROUND//resistance

def main():
    if not __debug__:
        raise RuntimeError('Please enable assertions.')
    root=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).resolve().parent
    # External upper endpoints in millionths, used for comparison only.
    upper2={100:11050275,1000:271663534}
    print('d B ceil(E*10^24) resistance_upper_times_10^36 lower_micro')
    for B in (100,1000):
        for d in (2,3,4):
            filename=('' if d==2 else 'dim%d-'%d)+str(B)+'.json'
            e,r,nu=check(root/filename,d,B)
            print(d,B,e,r,nu,flush=True)
            if d==3:
                assert nu>upper2[B]
                print('d3 lower minus supplied d2 upper in millionths:',nu-upper2[B])

if __name__=='__main__':
    main()
