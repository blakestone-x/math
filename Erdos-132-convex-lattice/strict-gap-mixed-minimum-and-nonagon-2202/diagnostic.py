"""Supplementary independent exact checks for the mixed minimum and nonagon proof."""
from fractions import Fraction as F
from itertools import combinations,product
s3lo,s3hi=F('1.73205'),F('1.73206')
assert s3lo**2<3<s3hi**2
D=F('1.1')
M=F('0.116')
assert 2*(D-1)/s3lo<M
assert 2/s3lo-1<F('.155') and 1-s3lo/2<F('.134')
H=F('.835')
assert 1-D*D/4>H**2
assert H**2-2*F('.155')*(D-1)>F('.81')**2
assert 2/(H+F('.81'))<F('1.23') and 1+F('1.23')**2<F('1.59')**2
assert F('1.59')*F('.155')<1
assert F('.134')/s3lo<F('.08')
u=1-F('.134')*M
assert u>F('.984') and 1/(2*u)<F('.509')
assert F('1.17')**2*(1-F('.509')**2)>1
assert F('1.17')*F('.134')/u<F('.2')
assert (s3hi+M)/2<1
def sinlo(deg):
    r=F(314,100)*deg/180
    return r-r**3/6
assert (D+2*M)**2<2
assert (D+3*M)**2<2+2*sinlo(4)
assert 1/(2*D)-2*M-2*M*M>F('.195')>F(22,7)*11/180
assert 1-s3lo/2<sinlo(10)
assert (D+5*M)**2<3
a,b=F('.66'),F('1.2')
assert 1-(D/2+2*M)**2>F('.62')**2
assert H-a*2*M-b*(2*M)**2>0
assert 2*H*a>D and 2*H*b>1+(a+2*b*M)**2
assert a+b*M<s3lo/2
a,b=F('.425'),F('.30')
assert 1-a*a/2>1/D and 1-b*b/2>(1+1/D)/2
assert 6*a+2*b>F(22,7)
# Number of pairs of integer/half-degree contact gaps making the
# 3-B arc shorter than 90 deg.  These test the linear inclusions only.
count=0
for x in range(120,240):
    for y in range(120,360-x):
        l=x+y
        assert 2*x+y>=360 and x+2*y>=360
        assert x-4*47>=-4*17 and 4*47-y<=4*17
        assert l+240-4*17>4*90
        count+=1
print('Rational guards OK; 3-contact angle tests:',count)
# 19-site application. Use every possible I-edge mask and vertex-cover
# mask, all e,j, both tree types.  Relax epsilon+r <= 3 independently.
cases=0
best={}
for i in range(4):
    B=10-i
    E=list(combinations(range(i),2))
    for mask in range(1<<len(E)):
        edges=[e for t,e in enumerate(E) if mask>>t&1]
        for cover in range(1<<i):
            if any(not ((cover>>v&1) or (cover>>w&1)) for v,w in edges):
                continue
            for e in range(8):
                for j in range(B+1):
                    if e+B+j<20:continue
                    for k in range(1,B+1):
                        for r,eps in ((3,0),(2,0),(2,1)):
                            ab=min(B,B-j+r)
                            if k==1 and B*M<1:
                                ab=min(ab,2)
                            total=eps+ab+(B-k)+3*i-cover.bit_count()+len(edges)
                            cases+=1
                            best[i]=max(total,best.get(i,0))
                            assert total<=19
print('Relaxed nonagon ledgers:',cases,'upper maxima by i:',best)
