from collections import Counter, deque
c=[0,3,7,2,7,4,0,5,0,3,4,0,7,2,6,3]
def sign(a,x):
    return 1-2*((a&x).bit_count()%2)
w=[sum(c[a]*sign(a,x) for a in range(16))
   for x in range(16)]
assert w==[53,9,-1,-5,-15,-3,-13,-25,
           3,-9,1,5,7,11,-11,-7]
assert len(set(w))==16 and max(c)==7
S={(a,b%7) for a,z in enumerate(c)
   for b in ([0] if z%2 else [])+
            [v for k in range(1,z//2+1) for v in (k,-k)]}
assert len(S)==53 and (0,0) not in S
assert all((a,-b%7) in S for a,b in S)
seen={(0,0)}
Q=deque(seen)
while Q:
    a,b=Q.popleft()
    for u,v in S:
        y=(a^u,(b+v)%7)
        if y not in seen:
            seen.add(y)
            Q.append(y)
assert len(seen)==112
spectrum=Counter()
for x in range(16):
    for k in range(7):
        coeff=[0]*7
        for a,b in S:
            coeff[b*k%7]+=sign(a,x)
        # Phi_7(z)=1+z+...+z^6.
        reduced=tuple(coeff[j]-coeff[6] for j in range(6))
        spectrum[reduced]+=1
simple=sorted(v[0] for v,n in spectrum.items()
              if n==1 and v[1:]==(0,)*5)
assert sum(n==1 for n in spectrum.values())==16
assert simple==sorted(w)
