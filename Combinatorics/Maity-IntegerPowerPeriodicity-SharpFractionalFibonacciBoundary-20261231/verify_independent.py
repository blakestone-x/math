# Independently generate tile images using the Fibonacci word recurrence,
# then find minimal widths by BFS through possible cut sets.
from collections import deque
S=['0','01']
while len(S)<9:
    S.append(S[-1]+S[-2])
A,B=S[8],S[7]
assert (len(A),len(B)) == (55,34)
corpus=[A+A,A+B,B+A]
def width(v, single):
    n=len(v)
    q=deque([(0,0)])
    seen={0}
    while q:
        i,c=q.popleft()
        if i==n: return c
        endpoints={i+1} if single else set()
        for p in range(1,(n-i)//2+1):
            end=i+p
            while end<n and v[end]==v[end-p]: end+=1
            for j in range(i+2*p,end+1): endpoints.add(j)
        for j in sorted(endpoints-seen):
            seen.add(j); q.append((j,c+1))
    return None
for n in range(1,32):
    fs={w[i:i+n] for w in corpus for i in range(len(w)-n+1)}
    lo=[width(f,False) for f in fs]
    hi=[width(f,True) for f in fs]
    print(n,len(fs),sum(x is None for x in lo),max(hi))
    if n>=16: assert all(x is not None and x<=3 for x in lo)
assert width('100101001',True)==5 and width(A[:5],True)==4
assert max(width(A[:n],True) for n in range(1,16))==4
print('sharp all-factor witness','100101001')
print('sharp prefix witness',A[:5],4)
