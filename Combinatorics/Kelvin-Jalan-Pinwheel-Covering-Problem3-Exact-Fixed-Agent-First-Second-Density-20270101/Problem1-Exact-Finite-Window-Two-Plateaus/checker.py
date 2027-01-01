from fractions import Fraction as F
from itertools import combinations_with_replacement
from functools import lru_cache

C=F(30221,24480)
def R(s,t):
    return (2+t)*sum((1/(F(2**j)+t) for j in range(s)),F(0))
def gap16(t):
    return (R(16,t)-3*C)/(2+t)
assert R(5,F(1))+F(3,32)==3*C
assert R(4,F(1,2))+F(3,16)-3*C==F(7,24480)>0
assert R(3,F(1,4))+F(3,8)-3*C==F(7,8160)>0
print('u=5 equality:',R(5,F(1))+F(3,32)==3*C)
print('u=4 margin:',R(4,F(1,2))+F(3,16)-3*C)
print('u=3 margin:',R(3,F(1,4))+F(3,8)-3*C)
all_count=fail_count=0
for M in range(2,8):
    tested=failed=0
    maximum=F(0)
    witnesses=[]
    for s in range(1,M):
        for b in combinations_with_replacement(range(3,max(M,3)+1),s):
            @lru_cache(None)
            def cover(left,rest):
                if left==0:return True
                for j,p in enumerate(b):
                    if rest[j]==0:
                        nxt=[max(0,x-1) for x in rest]
                        nxt[j]=p-1
                        if cover(left-1,tuple(nxt)):return True
                return False
            tested+=1
            if not cover(M,(0,)*s):
                failed+=1
                score=sum((F(1,x-1) for x in b),F(0))
                if score>maximum:
                    maximum=score
                    witnesses=[b]
                elif score==maximum:witnesses.append(b)
    assert maximum<=F(4,3)
    print('M,tested,failed,max,witnesses:',M,tested,failed,str(maximum),witnesses)
    all_count+=tested
    fail_count+=failed
assert all_count==632 and fail_count==178
assert 1/(1+F(1,8))+1/(2+F(1,8))>F(4,3)
print('total',all_count,'failed',fail_count)
print('PASS')
