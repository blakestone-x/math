import json,pathlib,subprocess,collections
src=pathlib.Path('input.py').read_text().split('if __name__')[0]
key='if not q:return int(all(v<=selected for e,v in needs.items() if e in selected))'
assert key in src
S={};exec(src.replace(key,'if not q:\n   if all(v<=selected for e,v in needs.items() if e in selected):STORE.append(sorted(selected))\n   return 1'),S)
def canon(u):return min(tuple(sorted(S['edge'](sg*a+t,sg*b+t) for a,b in u)) for sg in [-1,1] for t in range(11))
js=pathlib.Path('../h11-seven-diameters-complete-986/pure.cjs').read_text().split('const K=Number')[0]+"console.log(JSON.stringify(types().rows.map((r,i)=>[i,r.U])))"
J=json.loads(subprocess.check_output(['node','-e',js,'6']));cross={canon(u):i for i,u in J}
R=[]
for idx,U in enumerate(S['solve'](6)):
 A=set(sum((list(e) for e in U),[]))
 if len(A)!=8:continue
 Z=sorted(set(range(11))-A);C=[e for e in S['combinations'](Z,2) if all(S['allowed'](e,f) for f in U)]
 S['STORE']=[];S['masks'](U,6);W=S['STORE'];cs=set(C);F=[w for w in W if cs&set(w)]
 R.append(dict(idx=idx,raw_index=cross[canon(U)],U=U,Z=Z,C=C,before=len(W),after=len(F)))
expected=json.loads(pathlib.Path("census.json").read_text())
assert json.loads(json.dumps(R))==expected["rows"]
assert collections.Counter(len(r["C"]) for r in R)=={0:159,1:19,2:7}
print('TOTAL',len(R),sum(not r['C'] for r in R),sum(r['before'] for r in R),sum(r['after'] for r in R),dict(collections.Counter(len(r['C']) for r in R)))
