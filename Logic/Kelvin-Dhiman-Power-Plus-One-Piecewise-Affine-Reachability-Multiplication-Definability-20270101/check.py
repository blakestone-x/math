from math import gcd

def T(x,d,t,c=1):
    return x//d if x%d==0 else (d**t+1)*x+c

def core(x,d):
    assert x>0
    while x%d==0:x//=d
    return x

seeds=states=candidates=collisions=forced=order=fingerprints=scale=0
for d in range(2,17):
  for t in range(1,7):
    D=d**t;a=D+1
    for k in range(81):
      assert ((d**k-1)%(D-1)==0)==(k%t==0)
      order+=1
    for m in range(2,31):
      A=[a**i*D**(m-i)-1 for i in range(m+1)]
      expected=[A[0]]
      for i in range(1,m+1):
        expected += [d**s*A[i] for s in range(t,-1,-1)]
      actual=[A[0]]
      for _ in range((t+1)*m):actual.append(T(actual[-1],d,t))
      assert actual==expected and len(set(actual))==len(actual)
      states+=len(actual);seeds+=1
      prior=[x for x in actual[:-1] if x%D==0]
      expected_candidates=[D*A[i] for i in range(1,m)]+[d**s*A[m] for s in range(t,0,-1)]
      assert prior==expected_candidates
      candidates+=len(prior)
      prior_set=set(actual)
      for x in prior:
        assert D*x not in prior_set
        v=D*x
        for _ in range(t):v=T(v,d,t)
        assert v==x
        collisions+=1
      if (m-1)%d:
        z=(a**m-1)//D;b=(a**(m-1)-1)//D
        assert b%d and T(b,d,t)==z and T(d*z,d,t)==z and d*z!=b
        v=a**m-1;w=a**(m-1)-1
        for _ in range(t):v=T(v,d,t);w=T(w,d,t)
        assert v==z and w==b
        forced+=1
    for x in range(1,101):
      z=core(x,d)
      assert core(a*x,d)==a*z
      for j in range(8):
        assert (core(x+d**j,d)==core(z+1,d))==(x//z==d**j)
        fingerprints+=1
    for c in range(1,13):
      if gcd(c,d)!=1:continue
      for x in range(151):
        assert T(c*x,d,t,c)==c*T(x,d,t)
        scale+=1
print('PASS seeds',seeds,'initial states',states,'candidate classifications',candidates,'forbidden initial collisions',collisions,'predecessor witnesses',forced,'power congruences',order,'fingerprints',fingerprints,'scale identities',scale)

