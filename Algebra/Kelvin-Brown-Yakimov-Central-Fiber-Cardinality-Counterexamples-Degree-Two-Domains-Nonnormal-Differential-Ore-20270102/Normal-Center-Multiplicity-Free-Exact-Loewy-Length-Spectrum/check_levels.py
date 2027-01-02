"""Exact finite path-product diagnostics for ordered-level Loewy construction."""
def compositions(n):
    if n==0:
        yield ()
    else:
        for i in range(1,n+1):
            for rest in compositions(n-i):
                yield (i,)+rest

def check():
    count=0; products=0; level_spectra=0
    for s in range(2,11):
        spectrum=set()
        for sizes in compositions(s):
            E=len(sizes)
            if E==s:
                continue
            levels=[i for i,size in enumerate(sizes) for _ in range(size)]
            w=[[int(i!=j and levels[i]>=levels[j]) for j in range(s)] for i in range(s)]
            for i in range(s):
                for j in range(s):
                    for k in range(s):
                        assert w[i][j]+w[j][k]>=w[i][k]
                        products+=1
            layer={(i,j) for i in range(s) for j in range(s) if i!=j}
            depth=1
            while layer:
                following=set()
                for i,j in layer:
                    for k in range(s):
                        if j!=k:
                            products+=1
                            if w[i][j]+w[j][k]==w[i][k]:
                                following.add((i,k))
                depth+=1
                layer=following
                assert depth<=s
            assert depth==E+1
            spectrum.add(depth)
            count+=1
        assert spectrum==set(range(2,s+1))
        level_spectra+=1
    print(f"PASS {count} ordered level compositions; {products} triangle/path-product comparisons; {level_spectra} exact spectra")

if __name__=='__main__':
    check()
