// Exhaust active marks for two alternating positive 1×k rows.
function assignments(n,k){const z=[];function go(a){if(a.length===n){z.push(a);return;}for(let i=0;i<k;i++)go([...a,i]);}go([]);return z;}
function desc(p){return p.reduce((s,x,i)=>s+(i>0&&p[i-1]>x),0);}
function addsDescent(k,h,r){return h===0?r>0:h===2*k?r<2:h%2?r!==1:r===1;}
function unique(k,h,r){return r===1&&(h===0||h===2*k||h%2===0);}
function placement(k,n,h,r,l,sign){
 const D=new Set(),G=new Set(),M=new Map(),pred=new Map(),m=n-l;let marks=0;
 for(let a=0;a<=m;a++){
  const aa=assignments(a,k),bb=assignments(m-a,k);
  for(const w of aa)for(const z of bb){
   const c=Array.from({length:2*k},()=>[]);
   let baseA=r===0?l:0,baseB=a+(r<=1?l:0);
   for(let i=0;i<a;i++) c[2*w[i]].push(baseA+i+1);
   for(let i=0;i<m-a;i++) c[2*z[i]+1].push(baseB+i+1);
   const st=r===0?0:r===1?a:m;
   const q=Array.from({length:l},(_,i)=>st+1+i);
   if(sign<0)q.reverse();
   const p=[...c.slice(0,h).flat(),...q,...c.slice(h).flat()];
   const key=p.join(',');D.add(key);marks++;
   if(c.every(q=>q.length)) {
    if(r!==1&&h>0&&h<2*k&&h%2){
      const core=p.filter(v=>v!==q[0]).map(v=>v-(r===0));
      const cuts=[0];for(let u=1;u<core.length;u++)if(core[u-1]>core[u])cuts.push(u);cuts.push(core.length);
      if(cuts.length!==k+1)throw Error('unrecoverable active stage cuts');
      const j=(h-1)/2,d=c.slice(0,h).reduce((t,P)=>t+P.length,0);
      const low=core[d-1],high=core[d]-1;
      if(!(low<=a&&a<=high&&cuts[j]<d&&d<cuts[j+1]))throw Error('threshold formula failed');
      const mn=cuts.slice(0,-1).map(u=>core[u]),mx=cuts.slice(1).map(u=>core[u-1]);
      pred.set(key,Math.min(high,...mx.map(v=>v-1))-Math.max(low,...mn)+1);
      M.set(key,1+(M.get(key)||0));
    }
    if(G.has(key)&&unique(k,h,r))throw Error('same-length good collision '+[k,n,h,r,l,sign]);
    G.add(key);
   }
  }
 }
 for(const [key,x] of M)if(x!==pred.get(key))throw Error('exact threshold multiplicity failed');
 if(marks!==(m+1)*k**m)throw Error('bad mark count');
 return [D,G];
}
for(const k of [2,3])for(let n=1;n<=7;n++)for(let h=0;h<=2*k;h++)for(let r=0;r<3;r++){
 const [D,G]=placement(k,n,h,r,1,+1);
 if(addsDescent(k,h,r)&&[...G].some(x=>desc(x.split(',').map(Number))!==k))throw Error('wrong good descent count');
 if(!addsDescent(k,h,r)&&[...D].some(x=>desc(x.split(',').map(Number))>=k))throw Error('invisible failure');
}
for(const k of [2,3])for(let n=1;n<=8;n++)for(let j=1;j<k;j++)for(const sign of [-1,+1]){
 const good=new Set();
 for(let l=1;l<=n;l++){
  const [,G]=placement(k,n,2*j,1,l,sign);
  for(const key of G){if(good.has(key))throw Error('cross-length collision');good.add(key);}
 }
}
console.log('PASS signed seam recovery and complete singleton visibility matrix');
