function perms(n,f){const p=[];function rec(mask){if(p.length===n){f(p);return}for(let x=1;x<=n;x++)if(!(mask&(1<<x))){p.push(x);rec(mask|(1<<x));p.pop()}}rec(0)}
const ok=(x,m)=>{if(!x)throw Error(m)};
function counts(n,a,b){
 const s=a+b;let N=0,P=0,E=0,good=0,shapeFailed=0;
 perms(n,p=>{
  const mats=new Map();
  for(let h=0;h<=n;h++){
   const fits=(l,r,B)=>{let bot=0,top=n+1;for(let i=l;i<r;i++){const z=p[i];if(z<=h){if(z<=bot)return false;bot=z}else{if(B||z>=top)return false;top=z}}return true};
   const cut=[0];
   function rec(i,l){if(i===s){if(fits(l,n,false)){const k=cut.join(',');(mats.get(k)||mats.set(k,[]).get(k)).push(h)}return}
     for(let r=l;r<=n;r++)if(fits(l,r,i===a)){cut.push(r);rec(i+1,r);cut.pop()}}
   rec(0,0);
  }
  if(!mats.size)return;N++;P+=mats.size;
  const scans=[a,a+1];const vecs=[...mats.keys()].map(k=>k.split(',').map(Number));
  for(const v of vecs)for(const t of scans){const z=[...v];z[t]++;
   const h2=mats.get(z.join(','));if(h2&&mats.get(v.join(',')).some(h=>h2.includes(h)))E++;
  }
  const outs=v=>v.filter((_,i)=>!scans.includes(i)).join(',');
  if(mats.size<=1||vecs.some(v=>outs(v)!==outs(vecs[0])))return;
  const H=[...mats.values()].flat(), L=Math.min(...H), U=Math.max(...H),v=vecs[0];
  const l=v[a-1],r=v[a+2]??n;
  const stab=(row)=>p.map((z,i)=>[z,i+1]).filter(([z,i])=>l<i&&i<=r&&(row?z>U:z<=L));
  const T=stab(1), B=stab(0);
  const asc=T.filter((x,i)=>i+1<T.length&&x[0]<T[i+1][0]);const desc=B.filter((x,i)=>i+1<B.length&&x[0]>B[i+1][0]);if(asc.length!==1||desc.length!==1)return;
  const ta=asc[0][1],ti=T.findIndex(x=>x===asc[0]),tb=T[ti+1][1],di=B.findIndex(x=>x===desc[0]),right=B.some(x=>x[1]>=tb);
  if(!right || !B.some(x=>x[1]<=ta))return;good++;
  const c=Math.min(B[di+1][1]-1,tb-1);
  if(vecs.some(w=>w[a]!==c&&w[a+1]!==c))shapeFailed++;
  if(vecs.some(w=>w[a]<c&&w[a+1]===c)&&vecs.some(w=>w[a]===c&&w[a+1]>c))
    ok(vecs.some(w=>w[a]===c&&w[a+1]===c),"missing center");
 });return {n,a,b,N,P,E,good,shapeFailed};
}
for(const [a,b] of [[1,1],[1,2],[2,1]])console.log(JSON.stringify(counts(7,a,b)));