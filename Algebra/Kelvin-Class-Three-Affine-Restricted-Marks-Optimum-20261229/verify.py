def ceil_log2(x): return (x-1).bit_length()
checks=0
for s in range(3,17):
    D=1<<(s-2)
    for t in range(1<<(s-3),2*D):
        cmax=0
        for c in range(1,s):
            if (2**c-1)*D<=t*2**(c-1): cmax=c
        for k in range(ceil_log2(t+1),min(s,t)+1):
            rank=k+ceil_log2(t-k+1)
            assert rank-cmax>=s-2,(s,t,k,cmax)
            if s>=5: assert rank-cmax>=s-1,(s,t,k,cmax)
            checks+=1
print(checks,'exact rank-defect parameter checks passed.')
