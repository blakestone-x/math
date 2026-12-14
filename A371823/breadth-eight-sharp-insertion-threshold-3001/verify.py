p=[42,29,18,36,8,23,14,32,4,39,10,25,16,35,6,21,28,41,11,1,17,24,31,7,38,20,13,27,34,3,40,9,22,15,30,37,5,19,26,33,12,2]
def breadth(q):
    n=len(q)
    return min(min(j-i,n-j+i)+abs(q[i]-q[j]) for i in range(n) for j in range(i+1,n))
assert sorted(p)==list(range(1,43))
assert breadth(p)==8
assert [p.index(42-i) for i in (0,3,1,4,2,5)]==[0,9,17,24,30,35]
assert all(breadth(p[:i]+[43]+p[i:])<=7 for i in range(1,43))
print('Parent breadth 8; all 42 inserted children have breadth at most 7.')
