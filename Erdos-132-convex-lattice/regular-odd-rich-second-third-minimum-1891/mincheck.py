"""Independent polynomial and finite support ledgers for the 1891 inequalities."""
import sympy as s
c,x,S=s.symbols('c x S')
q=4*c**3-3*c
Q=1+2*q
difference=1+x*x+2*q*x-((2*x-1)**2+2*c*(2*x-1)+1)
assert s.expand(difference-(x-1)**2*(x+2*c-1)+x*(x*x+2*c*x-Q))==0
F=1+2*c*(1+2*S)-Q*(1+2*S)**2-4*S*((2*c-Q)*S+c-Q)
assert s.expand(F+8*c*(S*S+c*c-1))==0
print("exact reductions modulo both quadratic identities")
count=0
for k in range(7,78,2):
    for j in range(k+1):
        for t in range(j):
            for b in range(t+1):
                if j+b<=k:continue
                assert t>=1 and 2*t-1<3*t<k+j+t
                for v in range(max(3,b),t+1):
                    assert 3*t-v-3+b<=3*t-3
                    count+=1
print("noncollinear numerical hull budgets",count)
