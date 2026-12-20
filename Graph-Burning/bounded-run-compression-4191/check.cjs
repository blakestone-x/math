const assert=require('node:assert/strict');
let seed=886752;
function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;}
function sig(w,d){
  const c=new Array(2*d).fill(0);
  for(let i=0;i<w.length;i++) if(w[i]>=0){c[w[i]]++;c[d+w[i]]+=i+1;}
  return c.join(',');
}
function runs(w){
  let n=0,p=-1;
  for(const x of w){if(x>=0&&x!==p)n++;p=x;}
  return n;
}
function bound(w,d){return d*(w.filter(x=>x<0).length+1+3*d*(d-1));}
function lists(w,d){
  const p=Array.from({length:d},()=>Array.from({length:d},()=>[]));
  for(let i=0;i+1<w.length;i++) if(w[i]>=0&&w[i+1]>=0&&w[i]!==w[i+1]) p[w[i]][w[i+1]].push(i);
  return p;
}
function improvement(w,d){
  const p=lists(w,d);
  const after=(u,v,i)=>{
    const l=p[u][v];let a=0,b=l.length;
    while(a<b){const k=(a+b)>>1;if(l[k]<=i)a=k+1;else b=k;}
    return a;
  };
  for(let i=0;i+1<w.length;i++) if(w[i]>w[i+1]&&w[i+1]>=0){
    const u=w[i],v=w[i+1],q=[v],par=Array(d).fill(-1);par[v]=v;
    for(let k=0;k<q.length&&par[u]<0;k++){
      const a=q[k];
      for(let b=0;b<d;b++) if(par[b]<0&&p[a][b].length-after(a,b,i)>=3){par[b]=a;q.push(b);}
    }
    if(par[u]<0) continue;
    const path=[];let x=u;
    while(x!==v){path.push([par[x],x]);x=par[x];}
    const takes=[i];for(const [a,b] of path.reverse()){
      const candidates=p[a][b];let found=false;
      for(let k=after(a,b,i);k<candidates.length;k++){
        const j=candidates[k];
        if(takes.every(s=>Math.abs(s-j)>1)){takes.push(j);found=true;break;}
      }
      assert(found);
    }
    return takes;
  }
  return null;
}
let words=0,classes=0,swaps=0,longest=0,boundaryCases=0;
for(const [m,d] of [[9,3],[7,4],[10,2]]){
 for(let mask=0; mask<(1<<m);mask++){
  let holes=0;for(let k=0;k<m;k++)holes+=(mask>>k)&1;if(holes>2)continue;
  const first=new Map(), w=Array.from({length:m},(_,i)=>((mask>>i)&1)?-1:0);
  function visit(i){
    if(i===m){
      words++;const k=sig(w,d);if(first.has(k))return;
      first.set(k,w.slice());return;
    }
    if(w[i]<0){visit(i+1);return;}
    for(let a=0;a<d;a++){w[i]=a;visit(i+1);}
  }visit(0);
  for(const v of first.values()){classes++;assert(!improvement(v,d)); assert(runs(v)<=bound(v,d));}
 }
}
for(let z=0;z<160;z++){
 const d=2+rnd(5),m=60+rnd(130);
 const w=Array.from({length:m},()=>rnd(29)===0?-1:rnd(d));
 const signature=sig(w,d);
 while(true){
  const e=improvement(w,d);if(!e)break;
  assert(w[e[0]]>w[e[0]+1]);
  for(const j of e) [w[j],w[j+1]]=[w[j+1],w[j]];
  assert(sig(w,d)===signature);swaps++;
 }
 assert(runs(w)<=bound(w,d));longest=Math.max(longest,runs(w));
}
for(let d=1;d<=100;d++){
 const v=Array.from({length:2*d},(_,i)=>Math.min(i,2*d-1-i));
 assert(runs(v)===2*d-1); assert(!improvement(v,d));boundaryCases++;
}
console.log({words,classes,swaps,longest,boundaryCases});
