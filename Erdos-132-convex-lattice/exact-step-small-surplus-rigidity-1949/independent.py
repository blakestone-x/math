"""Alternative cap and signed-fold tests for 1949. All arithmetic integral."""
from itertools import combinations, product

def cap():
    # On each interval J-1 < 3w <= J use both endpoints, including
    # the one-sided enlarged-charge cost at the left endpoint.
    total=0
    for S in range(1,601):
        q=8*S+7
        for j in range(1,3*S+1):
            lo=max((j-1)*q,18*S+12)
            hi=j*q
            if lo>=hi:continue
            for x in (lo,hi):
                # x=3qw, savings q*2*sum(3w-t).
                save=2*j*x-q*j*(j-1)
                assert 3*x*(q-S-1)-q*x-9*q*min(j,S+1)*S-3*save>0
                total+=1
    return total

def folds():
    # Include deliberately short lists: any internally flanked pair
    # plus candidates shorter than a half turn are enough for this lift.
    passed=outside=overlap=0
    for steps1,steps2 in product([[1,1,1,1],[1,1,1,2],[3,1,1,1],[1,1,3,2],[4,1,1,2]],repeat=2):
        for step in range(1,5):
            for half in range(4*step+1,21*step+1):
                A=[sum(steps1[:i])*step for i in range(5)]
                B=[sum(steps2[:i])*step for i in range(5)]
                sums=sorted(set(a+b for a in A for b in B))
                for start in range(2*half):
                    def val(z):
                        d=(z+start)%(2*half)
                        return min(d,2*half-d)
                    if any(val(A[0]+b)>=val(A[1]+b) for b in B):continue
                    if any(val(a+B[0])>=val(a+B[1]) for a in A):continue
                    if any(val(a+b)>=val(c+b) for a,c in zip(A,A[1:]) for b in B):continue
                    if any(val(a+b)>=val(a+c) for b,c in zip(B,B[1:]) for a in A):continue
                    t=start if start<half else start-2*half
                    assert A[-1]<half and B[-1]<half
                    assert 0<t+sums[1] and t+sums[-2]<half
                    assert all(val(x)<val(y) for x,y in zip(sums,sums[1:]))
                    passed+=1
                    outside+=int(t<0 or t+sums[-1]>half)
                    overlap+=int(t==0)
    return passed,outside,overlap

if __name__=='__main__':
    if not __debug__:raise RuntimeError
    print('piecewise one-sided cap endpoints:',cap())
    print('admissible phase tables / strict folds / shared starts:',folds())
