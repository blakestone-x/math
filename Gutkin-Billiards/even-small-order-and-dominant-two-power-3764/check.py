from math import isqrt

n=186
Q1=n*(n*n-1)//6
Rnum=(n*n-1)*n**n
Rden=3*n*n*(n-1)**n
divs={e for d in range(1,isqrt(Q1)+1) if Q1%d==0 for e in (d,Q1//d)}
intervals=[]
for d in range(2,n-2,2):
    for C in (1,3,31,93):
        x=5**n*C
        y=n**d
        z=y*Rden
        lo=max(1,(x*Rnum+z-1)//z)
        hi=min(Q1,x//y)
        if lo<=hi:
            intervals.append((d,C,lo,hi))
            assert all(not lo<=v<=hi for v in divs)
assert intervals==[(56,1,749,823),(56,3,2245,2470),
                   (56,31,23195,25530),(56,93,69585,76591)]
assert all(pow(a,n,n*n)==1 for a in (5,37))
print(intervals)
