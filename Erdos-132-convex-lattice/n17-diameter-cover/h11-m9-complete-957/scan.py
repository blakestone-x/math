from pathlib import Path as P
import base64,zlib,json,sys
def collect(sec):
 K={'f1':8,'f2':4}[sec];r=[]; h=[0]*4;st=[0]*8;lines=[];jmissing=[]
 for j in range(K):
  p=P(f'logs/{sec}-{j}.log')
  if not p.exists() or not p.stat().st_size:jmissing.append(j);continue
  ls=p.read_text().splitlines();assert len(ls)==2 and ls[1].startswith('openzip ')
  a=json.loads(ls[0][7:]);assert a['J']==j and a['K']==K and set(a['stats'])<={sec}
  u=a['stats'].get(sec,[0]*8);v=a['h'].get(sec,[0]*4);assert u[7]==v[0]
  for i,q in enumerate(u):st[i]=max(q,st[i]) if i==6 else st[i]+q
  for i,q in enumerate(v):h[i]=max(q,h[i]) if i==3 else h[i]+q
  rr=json.loads(zlib.decompress(base64.b64decode(ls[1][8:]),-15));assert a['remaining']==len(rr)==v[0]-v[1];r+=rr
  lines.append(a)
 if not jmissing:assert (st[1],st[2])=={'f2':(106,2838),'f1':(326,17753)}[sec]
 return dict(sec=sec,K=K,missing=jmissing,stat=st,terminal=h,unproved=r,ledgers=lines)
if __name__=='__main__':
 for sec in ['f1','f2']:
  d=collect(sec);print(sec,'remaining shards',len(d['missing']),'d',d['stat'][2],'terminal',d['terminal'],'open',len(d['unproved']))
