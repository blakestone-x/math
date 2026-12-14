from fractions import Fraction as Q
from itertools import combinations

p = 15 * Q(3, 25) + Q(22, 7) * Q(11, 10)
assert p == Q(184, 35)
assert p*p < 32
assert (Q(11,10)+Q(3,25))**2 < 2
assert 7770**2 < 279**2*903
assert Q(16,75)>Q(21,100)
assert Q(3,25)**2>Q(3,225)

def pin_max(i):
    if i >= 5:
        return 100  # no pin graph bound used in these cases
    es = list(combinations(range(i),2))
    best = 0
    for b in range(1 << len(es)):
        edges = [e for t,e in enumerate(es) if b >> t & 1]
        if i==4 and len(edges)==6: continue
        vc = next(k for k in range(i+1) if any(
            all(x in c or y in c for x,y in edges)
            for c in combinations(range(i),k)))
        best = max(best,len(edges)-vc)
    return best
assert [pin_max(i) for i in range(5)] == [0,0,0,1,3]

R=set()
checked=0
for n in (23,24):
  for ten in (False,True):
    for h in range(3,n//2+1):
      for a in range(2*h+2,n+1):
        if (h==3 and a==8) or (h==4 and a==10): continue # 2180 or 2157
        for beta in range(1,h+1):
          for u in range(a-2*h-1):
            for i in range(n-a+1):
              B=n-a-i
              for r in range(h+1):
                for c in (range(2*r,B+1) if r else (0,)):
                  if 2*i>n-1-a-beta-u-c+r: continue
                  if 2*a+1+c-r>n-3+pin_max(i): continue
                  cap=2*h-r
                  if ten and (h==3 or (h==4 and beta==1)):
                    cap=min(cap, 2*h-2)
                  if 1+beta+u+i>cap: continue
                  if h>=5:
                    assert (n,h,a,beta,u,i,c,r)==(24,5,12,1,0,5,0,0)
                  elif h==4:
                    assert a in (11,12)
                    if a==12:
                      assert (n,beta,u,i,c,r,B)==(24,1,0,5,0,0,7)
                    if ten and beta==1:
                      assert a==11 and i==4 and u==0 and c-r<=n-23
                  else:
                    assert 9<=a<=11
                    if a==11:
                      assert (beta,u,i,c,r)==(1,0,4,0,0)
                    if ten:
                      assert a==9 or (n==24 and a==10)
                      if a==9 and n==23: assert c-r<=1
                      if a==10: assert c==r==0
                  R.add((n,ten,h,a))
                  checked+=1
print("pin residual maxima:",[pin_max(i) for i in range(5)])
print("population models passing necessary bounds:",checked)
print("rosters (n, ten, h, active):",sorted(R))
