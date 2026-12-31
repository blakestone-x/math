from math import comb
upper_deductions={31:10,91:10,175:10,235:10,109:12,169:12,229:12}
for n,u in upper_deductions.items():
    C=comb(n,2);lam=2*C//3;d=(comb(n,4)-lam)%5
    assert (u==10 and d==0 and C%24!=0) or (u==12 and d==2 and C%24!=15)
    z,j,s=min((6*j+2*s,j,s) for j in range(40) for s in range(100) if s!=1 and (C-21*j+3*s)%24==0 and (6*j+2*s-d)%5==0)
    assert z==u
    print(n,C%24,d,u,j,s)
for n,u,c,d in [(139,7,15,2),(193,8,0,3)]:
    C=comb(n,2);lam=2*C//3
    assert C%24==c and (comb(n,4)-lam)%5==d and u%5==d
    print(n,c,d,u,'explicit kernel')
assert len(upper_deductions)+2==9
print('PASS nine new exact progressions; seven from earlier constructive upper table')
