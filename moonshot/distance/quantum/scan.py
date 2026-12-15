"""Exact search for strict pairs within the family in the accompanying paper."""
def rem(a,b):
    while a and a.bit_length()>=b.bit_length():
        a^=b<<(a.bit_length()-b.bit_length())
    return a
def delta(L,M):
    v=1
    for _ in range(M):
        v ^= v<<1
        if v>>L: v ^= (1<<L)|1
    a,b=(1<<L)|1,v^1
    while b: a,b=b,rem(a,b)
    return a.bit_length()-1
def scan(h,limit=25000):
    out=[]
    for s in range(1,h+1):
        if h%s: continue
        t=h//s
        for L in range(4,limit//6+1):
            if (s*L)%3!=1: continue
            for M in range(6,limit//L+1,3):
                if delta(L,M): continue
                g=delta(s*L,t*M)
                if g: out.append((6*L*M,L,M,s,t,4+2*g,2*min(L,M)))
    return sorted(out)
if __name__=="__main__":
    for h in (2,3,4,5,6,7,9,11,13):
        print(h,scan(h,3600)[:3],flush=True)
