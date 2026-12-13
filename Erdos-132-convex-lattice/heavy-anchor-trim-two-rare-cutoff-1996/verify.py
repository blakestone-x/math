"""Rational and integral gates for the heavy-anchor trimming argument."""
from fractions import Fraction as F
from itertools import product
from collections import Counter

def arithmetic():
    n=10**19
    m=56000
    h=2150000
    assert m**4<n and h**3<n
    assert F(31,3)**4>F(45,2)**3
    assert F(2*n,n+2)>F('1.999')
    assert F(1,32)<F('.315')**3
    assert F(66,32**2*m*m)<F('.004')
    assert F(4,35)<F('1.68')*F('.261')**2
    u=F('.405')
    v=F('.609')
    assert F(2,3)-F('.261')-F(4,n)>u
    assert F(2,3)-F(2,35)>v
    loss=F(12*32,m)*(1/u+1/v)+32/(u*v*n)
    assert loss<F('.04')
    assert 72**4<43**4*8
    low=3*F('.96')**4*u*u*v/64
    pin=43/(m*v)
    a=2*10**9
    assert a*a<u*n and a*a<v*n
    rad=F(200,99)*(32/(m*u))**2+F(45,a)+2/(u*n)
    assert low>F('.0039')>F('.0034')>pin
    assert (F('.0034')-pin)**2>rad
    print('loss upper, frame lower, squared slack:',loss,low,(F('.0034')-pin)**2-rad)
    assert 17*F('.945')*n/2>8*n+31
    assert 2*(n-1)**2>F('1.99')*n*(n+2)
    assert 8<F('.001')*16*h*h and 1<F('.01')*h*h
    for inv,c,a,b,w,z,x in (
        (35,16,'.147','.425','1.347','1.279',F(1,15)),
        (15,32,'.054','.254','1.440','1.413',F('.2')),
        (5,64,'.012','.151','1.650','1.713',F('.5')),
        (2,256,'.008','.054','1.897','1.819',1/F('1.65'))):
        a,b,w,z=map(F,(a,b,w,z))
        assert (c+F('.01'))*inv/F('.65')<2150
        assert F('16.01')*(c+F('.01'))*inv**2/h<a
        assert F('3.4')**4<=b**4*c**3
        assert 2*(F('.65')+F('.35')*(x if c!=256 else F('.8')))<=w
        if c==256:
            assert 2*(F('.945')+F('.055')**2/F('.945'))<w
        assert 2/F('1.65')+x<=z
        s=F('1.99')-w-a-b
        t=F('1.99')-z-4*a/F('1.65')**2-b
        assert min(s,t)>0
        print('reciprocal endpoint, one/two-shell slacks:',inv,s,t)

def dis(x,y):
    return sum((a-b)**2 for a,b in zip(x,y))

def shells():
    radii=[5,10,13,15,25,65]
    circles=[[(a,b) for a in range(-r,r+1) for b in range(-r,r+1)
              if a*a+b*b==r*r] for r in radii]
    idx=range(len(circles))
    sizes=list(map(len,circles))
    pair={(i,j):Counter(dis(x,y) for x,y in product(circles[i],circles[j]))
          for i,j in product(idx,repeat=2)}
    m=u=count=0
    for i,j,k,l in product(idx,repeat=4):
        tab=pair[i,j]
        t=sum(c*pair[k,l][a] for a,c in tab.items())
        if sorted((i,j))==sorted((k,l)):
            m+=t
            continue
        v=sizes[i]*sizes[k]
        b=sizes[j]*sizes[l]
        assert max(t-32*v-34*b,0)**3<=32**3*(v*b)**2
        count+=1
        u+=t
    P=sum(sizes)
    assert m<=4*max(sizes)*P**2
    all_pairs=sum(pair.values(),Counter())
    assert sum(e*e for e in all_pairs.values())==m+u
    print('shell sites, unmatched quadruples, matched/unmatched comparisons:',P,count,m,u)

def swap():
    # Rational scale similarities carrying equal distances from pin
    # directions on radius r to radius s. All matching anchors swap radii.
    tested=passing=0
    for r,s in product(range(1,9),repeat=2):
        if r==s: continue
        for a in product(range(-10,11),repeat=2):
            b=[z*F(r,s) for z in a]
            tested+=1
            if all(dis((r*x,r*y),a)==dis((s*x,s*y),b)
                   for x,y in ((1,0),(0,1),(-1,0))):
                assert dis((0,0),a)==s*s and dis((0,0),b)==r*r
                passing+=1
    assert passing>0
    print('swapped anchor tests and successes:',tested,passing)

if __name__=='__main__':
    arithmetic()
    shells()
    swap()
