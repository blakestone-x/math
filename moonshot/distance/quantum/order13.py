"""Order certificate in F_2[T]/(1 + T + ... + T^12)."""
phi = (1 << 13) - 1
def mul(a,b):
    v=0
    while b:
        if b&1: v^=a
        a <<=1
        if a >> 12: a ^= phi
        b >>= 1
    return v
def power(a,n):
    v=1
    while n:
        if n&1:v=mul(v,a)
        n>>=1
        a=mul(a,a)
    return v
if __name__ == '__main__':
    print("Residues of powers 2^i mod 13:",[pow(2,j,13) for j in range(1,13)])
    for exp in (819,273,117,63,4095):
        v=power(3,exp)
        print("exponent",exp,"residue",hex(v),[j for j in range(12) if (v>>j)&1])
