"""Independent codimension/angle checks for 2293, Python 3.11, SymPy 1.14."""
from itertools import permutations,combinations
from fractions import Fraction as R
from collections import Counter
from sympy import symbols,expand,cancel
def edge(i,j):return tuple(sorted((i,j)))
V=range(6); pairs=set(combinations(V,2))
D={e for e in pairs if e[1]==e[0]+1}
def diag(w,e,f):
    if not set(e).isdisjoint(f):return None
    a,b,c,d=sorted(e+f,key=w.index)
    q={edge(a,c),edge(b,d)}
    return None if e in q else q
def orders():
    for p in permutations(range(1,6)):
        w=(0,)+p
        if all(not diag(w,e,f) for e,f in combinations(D,2)):yield w
Z=list(orders()); assert len(Z)==2
print('oriented realized crossing order candidates:', Z)
for w in Z:
    M={e for e in pairs-D if all((diag(w,e,f) or set())<=D for f in D)}
    sw={(0,3),(1,4),(2,5)}
    legs={(0,4),(1,5)}
    assert M==sw|legs
    J={edge(w[j-1],w[j]) for j in V}
    ordinary={(0,5),(1,4)}
    seam=J-ordinary
    assert seam=={(j,j+2) for j in range(4)}
    hist=Counter()
    # Enumerate missing sets; do not use the stronger selective diagonal
    # pricing in the author's supplemental calculation.
    for holes in range(1,6):
      for lost in combinations(M,holes):
        e=5-holes; marks=M-set(lost)
        for js in range(7):
          for occ0 in combinations(J,js):
            occ=set(occ0); t=len(seam&occ)
            for i in range(1,6):
                if e+js < 7+i:continue
                absent=set(V)-{v for p in occ for v in p}
                # Collected upper bound; don't presuppose the exceptional
                # ordinary vacancy or the exact support counts.
                assert len(absent)<=int(js==4)
                for small in (False,True):
                    if small:
                        if i<=2:continue
                    elif t>=3:
                        if e==4:continue
                        if t==4 or sw<=marks:
                            if marks!=sw and marks!=legs:continue
                    if not marks&legs:
                        assert t>=3 and marks==sw
                        assert (0,2) in occ or (3,5) in occ
                    if ordinary<=occ:
                        iso=1
                    else:
                        assert marks==sw and (e,js,i,t)==(3,5,1,4)
                        iso=4
                    upper=holes+12+i*(2+len(absent))+iso
                    assert upper<=20
                    hist[(small,e,js,i,upper)]+=1
    print('unrefined upper ledger',sorted(hist.items()))
# Slightly stronger angular threshold, then the actual interval in the proof.
d=R(12604,10000) # verify endpoint actually impossible
assert (1+2*d-d**2)**2<4*d**2*(d**2-1)
d=R(12605,10000); w=R(292,1000); t=R(173205,100000)
assert t*t < 3
assert w*(w+t)>d**2-1 and d+2*w*R(71,100)<t
assert 2*R(71,100)**2>1
assert (1-R(7,10))**2+2-t < R(1,2)
assert R(7,10)**2<R(1,2)
q=3*d*d/(5-2*d*d)
assert q<R(1618,1000)**2 and R(1618,1000)**2<1+R(1618,1000)
print('D/d square margin vs 1.618^2', R(1618,1000)**2-q)
# Cartesian identities, checked symbolically before inequalities.
D,p,x,y,U,V,L,K,r,s,u,v,a,b,c,h,k,g=symbols('D p x y U V L K r s u v a b c h k g')
assert expand((5-2*D**2)-3*(2-D)**2-(D-1)*(7-5*D))==0
# BF^2 from B=(1-yV,yK), F=(xU,xL), xU=(x^2-p)/2 and
# yV=(y^2-p)/2, U=cos(theta), V=cos(rho), etc.
f=(1-y*V-x*U)**2+(y*K-x*L)**2-1-2*p-2*x*y*(U*V-K*L)
assert cancel(expand(f).subs({L**2:1-U**2,K**2:1-V**2}).subs({U:(x*x-p)/(2*x),V:(y*y-p)/(2*y)}))==0
# X=(1-2b^2,2ab), Y=(2k^2,2hk) with b,k half-angle sines.
f=1-(1-2*b*b-2*k*k)**2-(2*a*b-2*h*k)**2-8*b*k*(a*h-b*k)
assert expand(expand(f).subs({a*a:1-b*b,h*h:1-k*k}))==0
# Pivot offsets u,v, cosines U,V and sines r,s. Expansion without
# making sign assumptions on the difference of vertical coordinates.
f=(D-u*U-v*V)**2+(u*r-v*s)**2-(1-p+2*u*v*(U*V-r*s))
f=expand(expand(f).subs({r*r:1-U**2,s*s:1-V**2}))
assert cancel(f.subs({U:(p+u*u)/(2*D*u), V:(p+v*v)/(2*D*v)}).subs(p,D**2-1))==0
# rationalized sigma/u where g=sqrt(1-D^2 r^2)
assert cancel((U-(D-1)*(D*U+g)/(D**2-1))*(U+g)-(D-1)*r*r-(U**2-g*g-(D**2-1)*r*r)/(D+1))==0
assert expand(1-(D**2-1)+2*(D-1)**2-(2-D)**2)==0
print('Cartesian identities verified')
