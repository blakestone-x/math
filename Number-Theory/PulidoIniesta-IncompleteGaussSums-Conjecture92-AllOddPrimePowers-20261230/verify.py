"""Exact finite replay with integer cyclotomic block arithmetic; no floats."""
cases = [(3,1),(3,2),(3,3),(5,2),(5,3),(7,2),(11,2)]
total = van_total = 0
for p,e in cases:
    w = p**e
    h = w//p
    count = vanishes = 0
    for K in range(2*w):
        c = [0]*w
        for L in range(1,2*w+1):
            k=K+L-1
            c[k*k%w] += 1 if k%2==0 else -1
            zero = all(c[r+j*h] == c[r] for r in range(h) for j in range(1,p))
            expected = L%2==0 and (L%w==0 or (2*K+L-1)%w==0)
            assert zero == expected, (p,e,K,L)
            if zero:
                assert not any(c)
            count+=1
            vanishes+=zero
    print(p,e,count,vanishes)
    total+=count; van_total+=vanishes
print("total",total,van_total)
