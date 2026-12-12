"""Independent lower certificates. Standard Python 3.9+ only."""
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
    # Squared rescaling (B/100)^2 ROUND/(2e) gives gradient cost at most B^2.
    scale=10000*2*e*60*A*A
    resistance=0
    for i,(_,p) in enumerate(panels):
        b=[scale+B*B*ROUND*x for x in p]
        resistance+=2*(mesh[i+1]-mesh[i])*reciprocal(b,scale)
    return e,resistance,10**12*Z*ROUND//resistance

# Dual choice based on midpoint interpolation, independent of energy rounding.
from math import isqrt
B=1329
N=84
G=10**12
def dual(path,shrink):
    z,k,s,rows=json.loads(path.read_text())
    assert len(rows)==1 and 2*z[-1]==Z and z[0]==0
    assert all(type(x) is int for x in z+rows[0]+[s])
    cells=[]
    for i,(x,y) in enumerate(zip(z,z[1:])):
        d=y-x
        assert d>0
        a,u,c,v=rows[0][2*i:2*i+4]
        controls=[3*Z*a,3*Z*a+d*u,3*Z*c-d*v,3*Z*c]
        for j in range(N):
            l=2*j+1
            value=sum(b*l**r*(2*N-l)**(3-r) for r,b in enumerate(weighted(controls)))
            den=20000*(A*(2*N)**3)**2
            g=G*s*shrink*den//(10**17*(den+B**2*value**2))
            assert g>0
            cells.append((d,g))
    assert 2*sum(d for d,g in cells)==Z*N
    I=Q(2*sum(d*g for d,g in cells),Z*N*G)
    J=Q(2*sum(d*g*g for d,g in cells),Z*N*G**2)
    return cells,(J+Q(B**2,20000))/I**2

# Bernstein endpoint value and endpoint slope functions, times three.
def grams():
    pol=[[3,3,0,0],[0,1,0,0],[0,0,3,3],[0,0,-1,0]]
    out=[]
    for j in range(3):
        gram=[]
        for p in pol:
            row=[]
            for q in pol:
                value=210*(square_int([a+b for a,b in zip(p,q)])-square_int(p)-square_int(q))
                assert value.denominator==1
                row.append(value.numerator)
            gram.append(row)
        out.append(gram)
        pol=[derivative(p) for p in pol]
    return out
M,L,K=grams()
P=10**60
def pivots(cells,k):
    # Local derivative unknowns are physical derivatives divided by Z*N.
    # Keep a two-node band. Eliminate one scalar at a time and round down
    # in quadratic form order by subtracting two extra diagonal units.
    D=Z*N
    prev=None
    for d,g in cells:
        # Exact effective lower coefficients times P, then rounded down.
        # c = C/R and a = U/D^2 on a unit cell.
        t=k*k
        R=G**2*D**4
        C=t*(t*G**2-g*g)*d**4
        U=t*d*d
        V=90*R+min(C,0)
        assert V>0
        # pi^4>90. Drop the positive remainder derivative term.
        b0=P*C*(V-2*C)//(R*V*d**3)
        b1=P*2*U//(D*D*d**3)
        b2=P*(V-8*U**2*G**2)//(V*d**3)
        def entry(i,j):
            return (b0*M[i][j]+b1*L[i][j]+b2*K[i][j])*d**(i%2+j%2)
        matrix=[[entry(i,j) for j in range(4)] for i in range(4)]
        if prev is None:
            prev=[r[2:] for r in matrix[2:]]
            continue
        for i in (0,1):
            for j in (0,1):
                matrix[i][j]+=prev[i][j]
        for r in (0,1):
            pivot=matrix[r][r]
            assert pivot>0,(k,'interior')
            for i in range(r+1,4):
                for j in range(i,4):
                    matrix[i][j]-=up(matrix[r][i]*matrix[r][j],pivot)+2*(i==j)
        prev=[[matrix[2][2],matrix[2][3]],[matrix[2][3],matrix[3][3]]]
    # Reflection at center cancels off-diagonal entries.
    assert prev[0][0]>0 and prev[1][1]>0,(k,'center',prev)
    return prev[0][0],prev[1][1]

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Assertions required')
    root=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).resolve().parent
    e,r,low=check(root/'dim3-1329.json',3,B)
    print('d3 energy x 10^24 rounded up:',e)
    print('d3 resistance x 10^36 rounded up:',r)
    print('d3 lower x 10^12:',low)
    cells,upper=dual(root/'1329.json',999999998)
    high=up(upper.numerator*10**12,upper.denominator)
    print('d2 proposed upper x 10^12:',high,flush=True)
    last=max(g for d,g in cells)//G
    results=[pivots(cells,k) for k in range(1,last+1)]
    print('d2 radii checked:',last)
    print('minimum terminal pivots:',min(a for a,b in results),min(b for a,b in results))
    assert low>high
    print('certified gap x 10^12 at least:',low-high)
