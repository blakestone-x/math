'use strict';
const assert=require('node:assert/strict');
let state=624321,mats=0,yes=0,fragmentChecks=0,fixtures=0;
const rand=n=>((state=(Math.imul(state,1664525)+1013904223)>>>0)>>>8)%n;
const bit=(m,v)=>(m>>v)&1;
for(let n=1;n<=3;n++) for(let it=0;it<250;it++){
 const k=2*n,A=Array.from({length:k},()=>Array(k).fill(false));
 const E=[],C=[];
 for(let j=rand(24);j>0;j--){
   const u=rand(n),v=rand(n), f=rand(2),s=rand(2);
   C.push([u,v,f,s]);
   const a=2*u+f,b=2*v+(1-f);
   A[a][b]=A[b^1][a^1]=true;
   E.push([a,b,s],[b^1,a^1,s]);
 }
 const R=A.map(x=>x.slice());for(let i=0;i<k;i++)R[i][i]=true;
 for(let j=0;j<k;j++)for(let x=0;x<k;x++)for(let y=0;y<k;y++)
   R[x][y]||=R[x][j]&&R[j][y];
 const pass=E.every(([a,b,s])=>!s||!R[b][a]);
 const check=w=>C.every(([u,v,f,s])=>(f?1:-1)*(w[u]+w[v])>=s);
 const w=[];
 const brute=i=>{
   if(i===n)return check(w);
   for(let a=-(k-1);a<=k-1;a++){w[i]=a;if(brute(i+1))return true;}
   return false;
 };
 assert.equal(pass,brute(0));
 if(pass) {
   const cls=R.map((r,x)=>r.findIndex((c,y)=>c&&R[y][x]));
   const rem=new Set(cls),rr=new Map();
   while(rem.size){
    const v=[...rem].find(v=>!E.some(([a,b])=>cls[a]!==v&&cls[b]===v&&rem.has(cls[a])));
    assert(v!==undefined);rr.set(v,rr.size);rem.delete(v);
   }
   const answer=Array.from({length:n},(_,v)=>rr.get(cls[2*v])-rr.get(cls[2*v+1]));
   assert(check(answer));yes++;
 }
 mats++;
}
for(let n=3;n<=10;n++) for(let om=0;om<1<<(n-2);om++){
 const omit=v=>v>0&&v<n-1&&bit(om,v-1);
 const runs=[];for(let v=1;v<n-1;v++)if(omit(v)&&!omit(v-1)){
  let t=v;while(omit(t+1))t++;runs.push([v,t]);
 }
 const edges=[];for(let e=0;e+1<n;e++)if(!omit(e)&&!omit(e+1))edges.push(e);
 for(let drop=0;drop<1<<edges.length;drop++){
  const J=new Set(edges.filter((_,i)=>bit(drop,i)));
  const weights=Array.from({length:n},(_,i)=>i*i-3*i-9);
  let fragments=0,ends=0;
  for(let v=0;v<n;v++)if(!omit(v)){
    if(v===0||omit(v-1)||J.has(v-1))fragments++;
    ends+=weights[v]*((v>0&&(omit(v-1)||J.has(v-1))?1:0)+(v<n-1&&(omit(v+1)||J.has(v))?1:0));
  }
  assert.equal(fragments,runs.length+J.size+1);
  assert.equal(ends,runs.reduce((s,[a,b])=>s+weights[a-1]+weights[b+1],0)+[...J].reduce((s,e)=>s+weights[e]+weights[e+1],0));
  fragmentChecks++;
 }
}
for(let k=3;k<=48;k++){
 const zs=Array.from({length:k},(_,i)=>'z'+i);
 const P=['x',...zs,'y',...zs.flatMap((_,i)=>['a'+i,'b'+((i+2)%k)+',0']),'e0',
  ...zs.flatMap((_,i)=>['b'+i+',1','b'+i+',2']),'e1'];
 const edges=[
  ...zs.flatMap((z,i)=>Array.from({length:3},(_,j)=>[z,'a'+i,'b'+i+','+j])),
  ['e0','e1','x'],['e0','e1','y']
 ];
 assert.equal(P.length,5*k+4);assert.equal(new Set(P).size,P.length);
 assert(P.slice(1).every((v,i)=>edges.every(ns=>!(ns.includes(v)&&ns.includes(P[i])))));
 const selected=edges.map((e,i)=>[i<3*k?e[1]:e[i%2],e[2]]);
 const count=v=>selected.filter(pair=>pair.includes(v)).length;
 const weight=v=>zs.includes(v)?0:v.startsWith('a')||v.startsWith('e')?-1:1;
 assert(zs.every(z=>count(z)===0));
 assert(P.every(v=>zs.includes(v)||count(v)%2===1));
 assert(selected.every(([v,w])=>weight(v)+weight(w)<=0));
 assert(P.slice(1).every((v,i)=>weight(v)+weight(P[i])>=0));
 assert.equal(weight(P[0])+weight(P[k+1]),2);
 fixtures++;
}
console.log({mats,yes,fragmentChecks,fixtures});
