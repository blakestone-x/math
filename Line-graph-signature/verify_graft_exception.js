"use strict";
// An exact check of the subdivided-K4 exception block, independent of the proof.
const es=[[0,2],[0,3],[1,2],[1,3],[2,3],[0,4],[1,4]];
function signature(a) {
  const n=a.length;if(n===0)return 0;
  const d=a.findIndex((r,i)=>r[i]!==0n);
  if(d>=0){
    const p=a[d][d],t=p>0n?1n:-1n,I=a.map((_,i)=>i).filter(i=>i!==d);
    return Number(t)+signature(I.map(i=>I.map(j=>t*(p*a[i][j]-a[i][d]*a[d][j]))));
  }
  for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(a[i][j]!==0n){
    const p=a[i][j],t=p>0n?1n:-1n,I=a.map((_,k)=>k).filter(k=>k!==i&&k!==j);
    return signature(I.map(k=>I.map(l=>t*(p*a[k][l]-a[k][i]*a[j][l]-a[k][j]*a[i][l]))));
  }
  return 0;
}
function form(pattern,pin) {
  const rel=Array.from({length:5},()=>[]),odd=[];
  for(const [i,[u,v]] of es.entries()) {
    const kind=(pattern>>(2*i))&3,s=kind%2?-1:1;
    if(kind>=2) {rel[u].push([v,s]);rel[v].push([u,s]);}
    else odd.push([u,v,s]);
  }
  const id=Array(5).fill(-2),sg=Array(5).fill(0);let dim=0;
  for(let u=0;u<5;u++) if(id[u]===-2){
    const group=[u];id[u]=dim;sg[u]=1;let zero=false;
    for(let j=0;j<group.length;j++){
      const v=group[j];if(pin&&v===4)zero=true;
      for(const [w,s] of rel[v]){
        if(id[w]===-2){id[w]=dim;sg[w]=sg[v]*s;group.push(w);}
        else if(sg[w]!==sg[v]*s)zero=true;
      }
    }
    if(zero)for(const v of group)id[v]=-1;else dim++;
  }
  const a=Array.from({length:dim},()=>Array(dim).fill(0n));
  for(const i of id) if(i>=0) a[i][i]++;
  for(const [u,v,s] of odd){
    const i=id[u],j=id[v];if(i<0||j<0)continue;
    const t=BigInt(s*sg[u]*sg[v]);a[i][j]+=t;a[j][i]+=t;
  }
  return a;
}
let max=-Infinity,count=0;
for(let k=0;k<4**es.length;k++)for(const pin of [false,true]){
  max=Math.max(max,signature(form(k,pin)));count++;
}
if(max!==3||count!==32768)throw Error("unexpected exact result");
console.log({count,maximumSignature:max});
