from pathlib import Path
import sys,json,subprocess,collections
P=Path(__file__).resolve().parent
s=(P/'input.py').read_text().split('if __name__')[0]
k='if not q:return int(all(v<=selected for e,v in needs.items() if e in selected))'
assert k in s
I={};exec(s.replace(k,'if not q:\n   if all(v<=selected for e,v in needs.items() if e in selected):STORE.append(sorted(selected))\n   return 1'),I)
def signatures(u):
 n=15
 for sign in (1,-1):
  for a in range(n):
   tr=lambda ed,a=a,sign=sign: tuple(sorted(((a+sign*ed[0])%n,(a+sign*ed[1])%n)))
   yield tuple(sorted(tr(ed) for ed in u)),tr
def canonical(u,f):
 _,tr=min(signatures(u),key=lambda v:v[0])
 key=tuple(sorted(tr(e) for e in u)); w={tuple(sorted(tr(e) for e in es)) for es in f}
 return key,w
def forest(u):
 d=list(range(15))
 def p(a):
  while d[a]!=a:a=d[a]
  return a
 for a,b in u:
  x,y=p(a),p(b)
  if x==y:return False
  d[x]=y
 return True
ip={}
for u in I['solve'](7):
 if not forest(u):continue
 assert I['profilecaps'](u)==4
 I['STORE']=[];I['masks'](u,14); k,ms=canonical(u,I['STORE'])
 assert k not in ip
 ip[k]=ms
program=(P/'pure.cjs').read_text().split('const K=Number')[0]+"""
const out=[];
for(const r of types().rows){
if (r.cyclic||seq(n).some(i=>seq(n).some(j=>j>i&&seq(n).some(l=>l>j&&r.U.every(e=>e.includes(i)||e.includes(j)||e.includes(l))))))continue;
const z=hull14(r);out.push([r.U,z.ds.map(b=>z.q.filter((e,i)=>b>>i&1))]);
}
console.log(JSON.stringify(out));
"""
j=json.loads(subprocess.check_output(['node','-e',program,'7'],text=True))
total=0
for u,w in j:
 k,Z=canonical(u,w)
 assert Z==ip.pop(k),(u,len(Z))
 total+=len(w)
assert not ip and len(j)==531 and total==56799
print('PASS exact independent Python and JavaScript mask sets:',len(j),'diameter orbits and',total,'markings')
