"""Deterministic exact combinatorial checks for enhanced asymptotic rank minor."""
import random
random.seed(156)
def wallset(s):
    z='0'+s+'0'
    return tuple(i for i in range(len(s)+1) if z[i:i+2]=='01')
def minor(L,m,full):
    n=L-m
    rows=[];cols=[]
    for a in range(2,m+1):
        for x in range(m-a+1):
            rows.append((a,x,'0'*(a-2)+'1'*(x+1)+'0'*(m-a+1-x),'0'*(a-2)+'1'*(m-a+2)))
    for b in list(range(m+1,L-1))+[L]:
        for y in range(1,b-m+1):
            if b==L:u='0'*n;v='1'*y+'0'*(n-y)
            else:u='0'*(b-m+1)+'1'*(L-b-1);v='1'*y+'0'*(b-m+1-y)+'1'*(L-b-1)
            cols.append((b,y,u,v))
    assert len(rows)==m*(m-1)//2
    assert len(cols)==1+n*(n-1)//2
    assert len(set((u,v) for _,_,u,v in rows))==len(rows)
    assert len(set((u,v) for _,_,u,v in cols))==len(cols)
    r=min(len(rows),len(cols));rows=rows[:r];cols=cols[:r]
    random.shuffle(cols)
    match={(a,b,x,m-a+1+y) for (a,x,*_),(b,y,*_) in zip(rows,cols)}
    assert len(match)==r
    checks=0
    inds=product_indices(r) if full else ((random.randrange(r),random.randrange(r)) for _ in range(min(r*r,10000))) if r else []
    for i,j in inds:
        a,x,u,v=rows[i];b,y,w,z=cols[j]
        inp=u+w;out=v+z
        expected=(a-2,b+1) if b<L else (a-2,)
        assert wallset(inp)==wallset(out)==expected
        assert wallset(u+z)!=wallset(v+w) # mixed LR/RL
        assert (m in wallset(u+z)) and (m not in wallset(v+w))
        assert inp[a-1:b].count('1')==x and out[a-1:b].count('1')==m-a+1+y
        assert ((a,b,x,m-a+1+y) in match)==(i==j)
        checks+=1
    return 2*r,checks
def product_indices(r):
    for i in range(r):
        for j in range(r):yield i,j
count=0
for L in range(2,17):
    for m in range(1,L):
        rank,checks=minor(L,m,True);count+=checks
print('Full all-cut tests L=2..16: 120 cuts, checked pairs',count)
for L in (24,32,64,96,128,256):
    r,checks=minor(L,L//2,False)
    print(f'L={L} central doubled matching minor {r}, ratio {r/L**2:.9f}, sampled pairs {checks}')
print('All finite lower-witness checks agree')
