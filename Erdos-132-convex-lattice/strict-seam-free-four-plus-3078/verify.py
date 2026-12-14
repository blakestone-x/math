from itertools import product
for n,i,c,r in product((23,24),range(5),range(14),range(7)):
    if c<2*r: continue
    t=2 if i==4 else 1
    if 23+c-r<=n-3+t:
        assert (n,i,c,r)==(24,4,0,0)
        assert n-11-i==9 and 3*i+t==14
assert (24-1-11-1)//2==5
print("n=23: no i<=4 original h=4,a=11 roster")
print("n=24: i=4 forces c=r=0, B=9, pin contacts=14")
print("remaining high-pin cap at n=24: i=5; active-pin pairs not assumed absent")
