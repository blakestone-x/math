import json,itertools
r=json.load(open('template72.json'));H=list(range(13));C=[0,2,3,4,5,8,9,10,11];leaves=[7,12,1];E={tuple(e)for e in r['D']};edge=lambda a,b:tuple(sorted((a,b)))
assert r['n']==13 and r['U']==[[0,6]] and len(E)==14
assert set(C)|set(leaves)==set(H)-{6}
assert {e for e in E if e[0] in C and e[1] in C}=={edge(C[i],C[(i+4)%9])for i in range(9)}
parents=[]
for p in leaves:
 J=[j for j,v in enumerate(C)if edge(p,v)in E];assert len(J)==1;parents+=J
assert parents==[0,4,5]
def gaps(S):
 S=sorted(S);return sorted((S[(i+1)%len(S)]-S[i])%9 for i in range(len(S)))
assert gaps(parents)==[1,4,4]
assert gaps([2,5,8])==[3,3,3]
assert all({(a+sg*j)%9 for j in parents}!={2,5,8}for sg in [-1,1]for a in range(9))
print('PASS exact C9 hull order, three singleton parents, and dihedral gap obstruction.')
