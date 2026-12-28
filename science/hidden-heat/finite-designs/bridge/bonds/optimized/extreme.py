"""Rational checks for the large-resistance law and all-resistance mean estimate."""
from fractions import Fraction as Q
from collections import defaultdict, deque
if not __debug__:
    raise RuntimeError("Enable Python assertions")

# The first seven entries in each row are bounds proved in the endpoint
# certificates. This script checks their all-resistance consequences.
def endpoints(x):
    r,p,d,c,P,D,C,ratio,a,b=map(Q,x)
    s=(P-p)/r
    tail=Q(420**2,43)
    assert d<ratio*p and d+r*c<ratio*P
    assert D<ratio*P and C<ratio*tail
    assert p-d>=a and s-c>=b
    assert P-D>=a+b*r and tail-C>=b
    print("Mean ratio below",ratio,"and integral gap above",a,"+",b,"R")

endpoints(['.25','1294.09','1162.42',4390,'2705.29','2028.27',2747,'.9','131.67',1254])
endpoints(['.60','2153.65','2112.30',5592,'5550.85','4649.38',3237,'.985','41.35',70])

# Modified specimen. Each row gives lower left x,y, width, height, k and
# the outward normal flux densities on left, right, bottom and top.
t=Q(9,8)
flows=[
 (0,14,3,2,1,0,Q(21,16),t,0),
 (3,14,1,2,1,-Q(21,16),t,Q(19,8),0),
 (3,13,1,1,1,t,t,t,-Q(19,8)),
 (4,13,28,3,200,-t,0,Q(699,224),0),
 (4,10,28,3,200,Q(1129,8),0,-9,-Q(699,224)),
 (4,1,28,9,200,0,0,0,9),
 (3,10,1,3,200,Q(285,2),-Q(1129,8),0,-t),
 (0,13,3,1,200,0,-t,Q(5,2),-t),
 (0,10,3,3,200,0,-Q(285,2),148,-Q(5,2)),
 (0,0,3,10,200,0,0,158,-148),
 (3,0,1,10,1,0,0,10,0),
 (4,0,28,1,6,0,0,1,0),
]
def label(x,y):
    if x<3:return 1 if y>=14 else 200
    if x<4:return 200 if 10<=y<13 else 1
    return 6 if y<1 else 200
def floating(x,y):
    return (x<3 and y>=14) or (x==3 and y>=13)

bulk=bottom=Q(0)
sides=defaultdict(list)
tiles={}
for x,y,w,h,k,l,r,b,u in flows:
    assert (l+r)*h+(b+u)*w==w*h
    bulk+=Q(w*h,3*k)*(l*l-l*r+r*r+b*b-b*u+u*u)
    for i in range(x,x+w):
        sides['H',i,y].append((b,(i,y)))
        sides['H',i,y+h].append((u,(i,y+h-1)))
        for j in range(y,y+h):
            assert k==label(i,j) and (i,j) not in tiles
            tiles[i,j]=k
    for j in range(y,y+h):
        sides['V',x,j].append((l,(x,j)))
        sides['V',x+w,j].append((r,(x+w-1,j)))
assert set(tiles)=={(i,j)for i in range(32)for j in range(16)}
for (s,i,j),edges in sides.items():
    if len(edges)==1:
        val=edges[0][0]
        if s=='H' and j==0:bottom+=Q(val**2,10)
        else:assert val==0
    else:
        assert len(edges)==2 and sum(e[0] for e in edges)==0
        if tiles[edges[0][1]]!=tiles[edges[1][1]]:
            for val,z in edges:
                assert val==(t if floating(*z) else -t if tiles[z]==200 and any(
                    floating(*p) for _,p in edges) else 0)
assert bulk<88**2 and bulk+bottom<124**2
print("Squared flux cost, fixed and finite",bulk,bulk+bottom)

def adjacent(z):
    i,j=z
    for n in ((i+1,j),(i-1,j),(i,j+1),(i,j-1)):
        if n in tiles:yield n

def distances(start):
    d={z:0 for z in start}
    q=deque(d)
    while q:
        z=q.popleft()
        for n in adjacent(z):
            if n not in d and tiles[n]==tiles[z]:
                d[n]=d[z]+1
                q.append(n)
    return d
d=distances([(i,0)for i in range(32)])
island=set(tiles)-set(d)
assert len(island)==9 and all(floating(*z) for z in island)
assert max(max(distances([z]).values()) for z in island)<=5
assert all(tiles[n]==200 for z in island for n in adjacent(z) if n not in island)
for z,m in d.items():
    if tiles[z]==1:
        assert z[0]==3 and z[1]<10 and z[1]+Q(1,3)+Q(1,10)<Q('3.1')**2
    else:assert Q(4*m+1,3*tiles[z])+Q(1,10)<Q('3.1')**2
    if tiles[z]==200:
        assert Q(4*(m+1),600)+Q(1,10)+Q(21,3)<Q('2.8')**2
diff=Q(420,43)-t
for R,cost in [(40,88),(50,124)]:
    assert diff*R>Q('3.3')*cost+Q(1,2)
    assert Q(420,43)*R>Q('3.6')*cost+Q(1,2)
    print("Threshold",R,"passed")
assert t/Q(420,43)==Q(129,1120)
