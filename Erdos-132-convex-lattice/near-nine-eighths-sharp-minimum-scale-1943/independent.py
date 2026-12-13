"""Independent half-angle elimination and translated-site tests for 1943."""
import sympy as s
from collections import Counter

t=s.symbols('t')
D=1/(1-4*t)
A=s.sqrt(1-t)
B=s.sqrt(1-9*t+16*t*t)
R=D/(2*A)
m=D*(A-B)
r=R-m
tau=D*(A+B)
c=1-2*t
for e in [m*tau-D**2+1, R**2+r**2+2*R*r*c-1,
          tau-R-r-2*R*c,
          (m-D+1)*(1+D-m)-2*D*m*(1-A)]:
    assert s.cancel(e)==0
print("t=sin(omega/2)^2: four elimination identities")
for f in [m,tau,m-D+1]:
    print(s.series(f,t,0,3))

tests=sites=extra=0
for f in [*range(4,151),192,257,1024,2047]:
    a=2*f
    for p,b in [(1,0),(7,1),(53,53),(1234,0),(2,17),(99,10**90)]:
        q=(a+1)*p+b
        # Site set prepared by walking an open alternating diameter path.
        V={((q+p)*j)%(2*q) for j in range(a)}
        assert len(V)==a
        T=sorted(V)
        g=[y-x for x,y in zip(T,T[1:]+[2*q])]
        assert min(g)==2*p
        assert sum(g)==2*q
        twice_turns=[x+y for x,y in zip(g,g[-1:]+g[:-1])]
        assert sum(twice_turns)==4*q
        regular=sum(h==4*p for h in twice_turns)
        assert a-4<=regular<=a and regular*p<=q
        # No site in the forbidden arc: closest-neighbor lookup around antipodes.
        from bisect import bisect_left
        diam=Counter()
        unit=0
        for x in V:
            y=(x+q)%(2*q)
            i=bisect_left(T,y)
            assert min((T[i%a]-y)%(2*q),(y-T[i-1])%(2*q))==p
            for h in (-1,1):
                z=(y+h*p)%(2*q)
                if z in V:
                    diam[x]+=1
                    # neighboring rays are at least 2p farther.
                    slot=bisect_left(T,z)
                    w=T[(slot+h)%a]
                    assert h*(w-z)%(2*q)>=2*p
                v=(y+h*3*p)%(2*q)
                unit+=int(v in V)
        assert Counter(diam.values())=={1:2,2:a-2}
        assert unit//2+sum(diam.values())==3*a-5+2*(b==0) and unit%2==0
        extra+=unit//2-a+3
        tests+=1
        sites+=a
print("translated-site fixtures, directed origins, extra endpairs:",tests,sites,extra)
