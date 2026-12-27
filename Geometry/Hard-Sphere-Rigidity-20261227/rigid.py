"""Rigid lattice plates, axial trusses and optional diagonal bracing.

Run python3 rigid.py for demonstrations (Python >=3.10).  Every certificate
uses integer arithmetic. Coordinates refer to a unit basis at 60 degrees.
This is a finite geometric construction check, not a simulation of all
allowed motions or a determination of best constants.
"""
from itertools import combinations, product
from math import isqrt
import argparse

def require(c,msg):
    if not c: raise ValueError(msg)

def norm2(p):
    return (sum(v*v for v in p)+sum(p)**2)//2
def add(p,q):
    return (p[0]+q[0],p[1]+q[1],p[2]+q[2])
def sub(p,q):
    return (p[0]-q[0],p[1]-q[1],p[2]-q[2])

ABC=((1,0,0),(0,1,0),(0,0,1))
T=((0,0,0),)+ABC
O=ABC+tuple(add(p,q) for p,q in combinations(ABC,2))
CELL=T+O[3:]
STEPS=tuple(x for x in product(range(-1,2),repeat=3) if norm2(x)==1)
HALF=tuple(x for x in STEPS if x>(0,0,0))

def check_cell():
    require(len(STEPS)==12,'unit shell')
    require(all(norm2(sub(p,q))==1 for p,q in combinations(T,2)),'tetrahedron')
    diags=[(p,q) for p,q in combinations(O,2) if norm2(sub(p,q))==2]
    require(len(diags)==3 and len(set(v for pair in diags for v in pair))==6,'opposites')
    require(all(norm2(sub(p,q)) in (1,2) for p,q in combinations(O,2)),'octahedron')
    for a in ABC:
        intersection=set(O)&{add(p,a) for p in T}
        require(len(intersection)==3 and all(norm2(sub(p,q))==1 for p,q in combinations(intersection,2)), 'gluing')
    filler=(1,1,-1)
    require(all(norm2(sub(filler,p))==1 for p in ((0,1,0),(1,0,0),(1,1,0))), 'padding')

def parameters(n,s):
    require(n>0 and s>=4 and s%2==0,'positive n and even s >= 4')
    L=s*s
    require(L*L<=n,'require L <= sqrt(n)')
    if n<L**3:
        # R = s ceil(3 sqrt(n)/L)
        R=s*(1+isqrt(9*n-1)//L)
        return L,1,R
    q=1
    while (q*L)**3<8*n:
        q+=1
    return L,q,q*L

def lattice_sites(L,s,h,R):
    # At every site attach the same T and O blocks. Each new site has a
    # coordinate neighbor already installed. This certifies rigid gluing.
    sites=set()
    def put(x,y,z):
        p=x,y,z
        if p in sites: return
        if sites:
            require(any(add(p,d) in sites or sub(p,d) in sites for d in ABC),'disconnected cell')
        sites.add(p)
    for z in range(0,h*L+1,L):
        for x in range(R+1):
            for y in range(R+1):
                put(x,y,z)
        if z<h*L:
            for x in range(0,R+1,s):
                for y in range(0,R+1,s):
                    for k in range(1,L):
                        put(x,y,z+k)
    if h>1:
        # Staircases in the xz and yz directions. Each riser/tread pair
        # contains a straight diagonal unit bond between lattice sites.
        for z in range(0,h*L,L):
            for fixed in range(0,R+1,L):
                for j in range(0,R,L):
                    for t in range(L):
                        i=j+L-t-1
                        put(i,fixed,z+t)
                        put(i,fixed,z+t+1)
                        put(fixed,i,z+t)
                        put(fixed,i,z+t+1)
        # Independently walk every edge of the scaled cells.
        cube=tuple(product((0,1),repeat=3))
        edges=[(a,b) for a,b in combinations(cube,2) if norm2(sub(b,a))==1]
        require(len(edges)==18,'wrong coarse cell')
        for origin in product(range(0,R,L),range(0,R,L),range(0,h*L,L)):
            for a,b in edges:
                v=add(origin,tuple(L*t for t in a))
                direction=sub(b,a)
                for j in range(L+1):
                    require(v in sites,'coarse edge site missing')
                    v=add(v,direction)
    return sites

def construct(n,s):
    check_cell()
    L,h,R=parameters(n,s)
    sites=lattice_sites(L,s,h,R)
    balls={add(p,v) for p in sites for v in CELL}
    frame=len(balls)
    num_sites=len(sites)
    del sites
    left=n-frame
    require(left>=0, f'frame has {frame} sites, enlarge scale')
    rows,pad=divmod(left,L-2)
    choices=[i for i in range(2,R,2) if i%s]
    require(h*len(choices)**2>=rows,'unfilled rows')
    for index,(z,x,y) in enumerate(product(range(0,h*L,L),choices,choices)):
        if index==rows: break
        start=(x,y,z+1)
        end=(x,y,z+L)
        require(start in balls and end in balls and norm2(sub(end,start))==(L-1)**2, 'taut row')
        for k in range(2,L):
            p=(x,y,z+k)
            require(p not in balls,'overlapping rows')
            balls.add(p)
    for i in range(pad):
        x,y=divmod(i,R)
        require((x+1,y+1,-1) not in balls and all(p in balls for p in ((x+1,y,0),(x,y+1,0),(x+1,y+1,0))), 'pad anchor')
        balls.add((x+1,y+1,-1))
    require(len(balls)==n,'not exact size')
    m=sum((x+a,y+b,z+c) in balls for x,y,z in balls for a,b,c in HALF)
    require(m-n<=12*(frame+pad),'contact bound')
    require(4*m<=(3*(m-n)+1)**2,'diameter lower bound')
    require(all(0<=x<=R+1 and 0<=y<=R+1 and -1<=z<=h*L+1 for x,y,z in balls),'box')
    return dict(n=n,s=s,L=L,layers=h,cap_width=R,cell_sites=num_sites,
                frame_balls=frame,rows=rows,pad=pad,contacts=m,excess=m-n,
                diameter_bound=2*R+h*L+4)

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--case',type=int,nargs=2,metavar=('N','S'),action='append')
    args=parser.parse_args()
    for n,s in args.case or [(50_000,14),(100_000,16),(1_000_000,10)]:
        print(construct(n,s),flush=True)
