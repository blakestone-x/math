"""Independent structural and interval tests; not a geometric enumeration."""
from fractions import Fraction as F
from itertools import combinations,product
from math import factorial

def cos(x,n):
    return sum((-1)**i*x**(2*i)/factorial(2*i) for i in range(n+1))
def sin(x,n):
    return sum((-1)**i*x**(2*i+1)/factorial(2*i+1) for i in range(n+1))
D=F('1.174');m=F('.1962');lo=F('3.1415926');hi=F('3.1415927')
assert cos(F('.551'),5)>1/D and cos(F('.387'),5)>(1+1/D)/2
assert 2*F('.551')+min(6*F('.387'),1-1/D+2*F('2.449')*F('.387'),4*F('1.414')*F('.387'))>hi
assert (m+F('1.73205'))*m>D*D-1
assert 2*sin(F('1.283')/2,5)>1+m
assert sin(F('1.283')/2,5)>F('.932')*F('1.283')/2
assert 2*F('.932')*lo-11*m>D*hi
assert 3*D*m+4*m*m<1
assert D+2*m<2*sin(52*lo/180,5)
assert D+3*m<2*sin(62*lo/180,5)
assert D+F('2.5')*m<F('1.732')*F('.995') and F('.995')**2<1-m*m/4
assert 1+2*F('1.733')*(1-1/D)<2*sin(50*lo/180,5)
assert (1-6*D*m-9*m*m)/(2*D)>cos(109*lo/180,6)
assert sin(F('.65'),5)>(1+m)/2
assert F('1.732')-1-hi/6>F('.208')
assert F('.208')-F('.405')**3/6>F('0.125')
assert F('.984')**2<F('.969') and sin(F('.63')-hi/6,5)>m/(2*F('.984'))
assert cos(F('.63'),5)>F('.8') and F('.8')*(F('2.645')-1)/2+F('1.732')/4>1
print("Independent transfer margins: OK")

# Test every edge of paths and each possible position of an added leaf.
checked=0
for r in range(7,20):
    for leaf in [-1]+list(range(1,r-1)):
        edges={(j,j+1) for j in range(r-1)}
        if leaf!=-1:edges.add((leaf,r))
        for E in edges:
            bad=set(E)
            for J in edges:
                if set(J).intersection(E):bad.update(J)
            assert any(max(J)<r and not bad.intersection(J) for J in edges)
            checked+=1
print("diameter cap tests:",checked)

def fee(i):
    # Enumerate every unsupported graph and its unsaturated covers.
    pairs=list(combinations(range(i),2))
    best=-1
    for mask in product((0,1),repeat=len(pairs)):
        for lose in product((0,1),repeat=i):
            if all(not x or lose[j]+lose[k] for (j,k),x in zip(pairs,mask)):
                best=max(best,3*i-sum(lose)+sum(mask))
    return best
fees=[fee(i) for i in range(4)]
assert fees==[0,3,6,10]
# Build actual path words with breaks rather than an incidence inequality.
# Labels 0 unattached, 1 attached single, 2 attached double. L counts
# adjacencies of 1 and 2. Adjacent 2s are impossible.
path={(None,0,0,0,0)}
profiles={}
for n in range(1,10):
    nxt=set()
    for (last,one,two,edges,L) in path:
        for c in range(3):
            for edge in range(1+int(last is not None and not(last==c==2))):
                nxt.add((c,one+int(c==1),two+int(c==2),edges+edge,L+int(edge and {last,c}=={1,2})))
    path=nxt
    profiles[n]={p[1:] for p in path}
print("unsupported maxima:",fees,"supported path profile counts:",[len(v) for v in profiles.values()])
best=[-1]*3
for a in range(10,20):
    for r in range(7,a+1):
        for b in range(20-a):
            i=19-a-b
            u=a-r
            for j in range(min(b,r)+1):
                if b+j+r-1<20:continue
                assert i<len(fees) and b>=2
                best[0]=max(best[0],u+b+3*i+i*(i-1)//2)
                best[1]=max(best[1],u+b+3*i+i*(i-1)//2+b-j)
                for one,two,edges,L in profiles[b]:
                    if one>b-j or two>j:continue
                    v=max(0,(L-1)//2)
                    if v>u:continue
                    value=u-v+one+two+edges+fees[i]
                    best[2]=max(best[2],value)
assert max(best)<=19
print("minimum-edge upper bounds in the three m ranges:",best)