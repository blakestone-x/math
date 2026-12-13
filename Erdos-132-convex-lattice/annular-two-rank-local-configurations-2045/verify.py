"""Integer bounding boxes: argument opening toward one side of a pin."""
from fractions import Fraction as F
from itertools import product

# Units .001 throughout. The containing band is enlarged to width .867.
def endpoints(rlo,rhi,hlo,hhi,p,q):
    x=rhi+hlo
    u=p[0]
    upper=((rhi+867)**2-x*x-u*u,2*x*u)
    lowers=[]
    for h in (hlo,hhi):
        x=rlo+h
        for v in q:
            lowers.append((rlo*rlo-x*x-v*v,2*x*v))
    lower=lowers[0]
    for a,b in lowers[1:]:
        if a*lower[1]<b*lower[0]:lower=(a,b)
    return upper,lower

def certify(z,w,k,l):
    a,b=z
    c,d=w
    assert abs(a)<b and abs(c)<d
    if a*d<=b*c:return # no strictly ordered rays here
    delta=k*b*d-l*a*c
    assert delta<0 or (b*b-a*a)*(d*d-c*c)*l*l > delta*delta

def bins(a,b,w):
    return [(p,min(p+w,b)) for p in range(a,b,w)]

assert F(867,1000)**2>F(3,4)
assert 16*F('1.06')*F('1.927')*F(22,7)**2<18**2
one=(1000,1000)
cases=[('mm',one,one,0,1)]
for s in bins(1000,1300,20):
    cases.extend([('small dd',s,s,0,1),('small dm',s,one,0,1),
                  ('small md',one,s,0,1)])
for s in bins(1300,2000,20):
    cases.extend([('large dd',s,s,1,2),('large dm',s,one,1,2),
                  ('large md',one,s,-1,2)])
counts={}
for name,p,q,k,l in cases:
    for (r,R),(h,H) in product(bins(1060,3250,50),bins(0,867,40)):
        a,b=endpoints(r,R,h,H,p,q)
        certify(a,b,k,l)
        counts[name]=counts.get(name,0)+1
for name,count in counts.items():
    print(name,count)
assert sum(counts.values())==151*44*22
print('radial and angular guards: PASS;',sum(counts.values()),'boxes')
