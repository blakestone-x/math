from fractions import Fraction as F
N=2400
a=[F(0),F(1)]
for n in range(1,N): a.append(a[-1]+(a[-1]-a[n//2])/n)
D=[a[i+1]-a[i] for i in range(N)]
lo=min(D[i]*i*(i+1) for i in range(N//2,N))
hi=max(D[i]*(i+4)*(i+5) for i in range(N//2,N))
L=a[N]+lo/N; U=a[N]+hi/(N+4)
scale=10**9
print(a[N]*scale//1,lo*scale//1,-(-hi*scale//1),L*scale//1,-(-U*scale//1))
# 5140800251 13266972324 13377714538 5146328156 5146365025

assert F(5146328156,10**9)<L<=U<F(5146365025,10**9)
print("strict_interval=True")
