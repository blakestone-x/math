# Supplementary analytic guard and shore-account stress; not a geometric certificate.
from fractions import Fraction as R
from itertools import product
from collections import Counter
assert __debug__
p=R(1,3)
D,d,h=map(R,["1.155",".89","1.732"])
assert D**2>1+p and h*h<3 and d*d<1-p/h
assert D*D<2*d*d and D*(D-1)<1 and D+1<h*(3-D)
assert R('.73')**2<d*d-R(1,4)
assert 3/(4*(1+h/2)*(h/2+R('.73')))<(h-1)/(h+1)
a=R('.68'); c=R('.715')
assert (D+1)*(1-D/h)>c and c>p and a*a>p
assert 1/(2*d)<R('.6')
assert a-c/a+(1-c)/R('.8')<0 and 4*a*a*R('.8')**2>1
assert R('.285')/R('1.6')<R('.5')
assert 2*((D+1)/(2*h)+(D-1)/2)**2<1
assert (1+R('.415'))**2>2 and D-1<R('.415')
assert R('.707')**2<R('.5') and R('.867')**2>R('.75')
assert R('.415')**2+R('.16')**2<d*d and h*(h-D+1)>D+1 and h*(h-1)>p
# Stress the elementary identities used to eliminate the two heights.
# First identity: x^2/4-(D-H)^2=2H(D-H) follows by D^2-H^2=x^2/4.
# Second identity: H^2-z^2=xy-x^2/4+(x-y)^2/4=y(2x+y)/4.
for i,j in product(range(1,72),range(1,72)):
    x,y=R(i,72),R(j,72)
    assert (x+y)**2/4-(x-y)**2/4==x*y
    assert x*y-x*x/4+(x-y)**2/4==y*(2*x+y)/4
print('rational guards and trapezoid identities OK')
# Vary both junctions and zero through four singles at each end, 
# keeping every internal position as well as the two extremes.
states=Counter();maxima=Counter()
for leaf,occ,nums in product(product((0,1),repeat=2),product((0,1),repeat=2),product(range(5),repeat=4)):
    # A support is indexed by shore s, offset j. (s,leaf[s]) is NOT
    # its leaf rule; rather leaf[j] tells which shore carries leaf j.
    def shore(s):
        left,right=nums[2*s:2*s+2]
        return [(0,t) for t in range(left)]+([(2,None)] if occ[s] else [])+[(1,t) for t in range(right-1,-1,-1)]
    def supports(x):
        return {0,1} if x[0]==2 else {x[0]}
    def ok(s,x,y):
        j,l=x
        if j==2:return True
        ordinary=(l+1==nums[2*s+j] and not occ[s])
        seam=(l==0 and leaf[j]==s and j in supports(y))
        return ordinary or seam
    a,b=map(shore,range(2))
    edges=[(i,j) for i,x in enumerate(a) for j,y in enumerate(b) if ok(0,x,y) and ok(1,y,x)]
    heavy=sum(nums[2*leaf[j]+j]>1 for j in range(2))
    for legs in range(3):
        q=4-sum(occ)-legs
        # (shore, list position) for possible pin targets.
        cand=[]
        if not legs:
            for si,ss in enumerate((a,b)):
                if occ[1-si]:continue
                for idx,(j,t) in enumerate(ss):
                    if (occ[si] and j==2) or (not occ[si] and j!=2 and t+1==nums[2*si+j]):
                        cand.append((si,idx))
        for sel in range(1<<len(cand)):
            T={x for i,x in enumerate(cand) if sel>>i&1}
            pool=[(i,j) for i,j in edges if not ((0,i) in T and (1,j) in T)
                  and (q or (a[i][0]==2)==(b[j][0]==2))]
            best=0
            for mask in range(1<<len(pool)):
                chosen=[e for l,e in enumerate(pool) if mask>>l&1]
                if len(chosen)<=best:continue
                if any((i-u)*(j-v)<0 or i==u and j!=v and supports(b[j])&supports(b[v]) or j==v and i!=u and supports(a[i])&supports(a[u])
                       for i,j in chosen for u,v in chosen):continue
                best=len(chosen)
            val=best+len(T)-heavy
            assert val<=1+q
            key=q,len(T)
            states[key]+=1
            maxima[key]=max(maxima[key],val)
print('ordered layouts including target masks',sum(states.values()))
print('peak by missing,target',sorted(maxima.items()))
