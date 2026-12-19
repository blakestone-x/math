"use strict";
function check(x,why){if(!x)throw Error(why);}
function words(k,r,visit,w=[]){if(!r)return visit(w);for(let j=1;j<=k;j++){w.push(j);words(k,r-1,visit,w);w.pop();}}
function perms(k,visit,p=[],m=0){if(p.length===k)return visit(p);for(let j=0;j<k;j++)if(!(m>>j&1)){p.push(j);perms(k,visit,p,m|(1<<j));p.pop();}}
function sort(w){return w.map((_,i)=>i).sort((a,b)=>w[a]-w[b]||a-b).join("");}
function numberDes(p){return p.reduce((c,v,i)=>c+(i>0&&p[i-1]>v),0);}
let wordChecks=0,criterion=0,positivity=0,complements=0,geometry=0,counts=0;
for(let k=2;k<=4;k++)for(let r=2;r<=7;r++){
 const bound=new Map(),all=Array.from({length:r},()=>Array(k).fill(0));
 words(k,r,w=>{
  const p=sort(w);if(!bound.has(p)){bound.set(p,Array.from({length:r},()=>Array(k).fill(0)));}
  const a=bound.get(p),wt=w.reduce((z,j)=>z*(2*j+1),1);
  for(let h=0;h<r;h++){const j=w[h]-1; a[h][j]+=wt/(2*w[h]+1);all[h][j]+=wt/(2*w[h]+1);}
  const s=p.split("").map(Number);
  check(s.every((a,i)=>!i||w[s[i-1]]<w[a]||w[s[i-1]]===w[a]&&s[i-1]<a),"stable-sort criterion");
  wordChecks++;
 });
 for(const row of all)for(const x of row){check(x===(k*(k+2))**(r-1),"sum of all pattern coefficients");complements++;}
 perms(r,p=>{
  const key=p.join(""),possible=numberDes(p)<k;
  check(bound.has(key)===possible,"descent feasibility");criterion++;
  if(possible){check(bound.get(key).some(a=>a.some(v=>v!==a[0])),"positive Bernstein coefficient contrast");positivity++;}
  if(k===4&&r===2&&key==="10"){
   const matrix=bound.get(key);
   for(let j=1;j<=k;j++){let lo=0,hi=0;for(let i=1;i<j;i++)lo+=2*i+1;for(let i=j+1;i<=k;i++)hi+=2*i+1;
    check(matrix[0][j-1]===lo&&matrix[1][j-1]===hi,"inversion reduction");
   }
  }
 });
}
function choose(n,r,visit,a=[],i=0){if(!r)return visit(a);for(let h=i;h+r<=n;h++){a.push(h);choose(n,r-1,visit,a,h+1);a.pop();}}
function permutation(tokens,k){
 const st=Array.from({length:k},()=>[]); const labels=[],bands=[];
 for(let b=0;b<tokens.length;b++){
  const tok=tokens[b], arr=Array.from({length:k},()=>[]);
  for(const j of tok){arr[j-1].push(labels.length);labels.push(j);bands.push(b);}
  for(let j=0;j<k;j++)st[j].push(...arr[j].reverse());
 }
 const rank=[];st.flat().forEach((t,i)=>{rank[t]=i;});return {labels,bands,rank};
}
function test(tokens,k){
 const {labels,bands,rank}=permutation(tokens,k),n=labels.length;
 for(let r=2;r<=Math.min(n,5);r++){
  let bad=0;const m=new Map();
  choose(n,r,I=>{
   const actual=I.map((_,j)=>j).sort((i,j)=>rank[I[i]]-rank[I[j]]).join("");
   const ideal=sort(I.map(i=>labels[i]));
   if(new Set(I.map(i=>bands[i])).size===r)check(actual===ideal,"cross-band stable sort");
   else bad++;
   m.set(actual,(m.get(actual)||0)+1);m.set(ideal,(m.get(ideal)||0)-1);geometry++;
  });
  for(const x of m.values()){check(Math.abs(x)<=bad,"collision count bound");counts++;}
 }
}
const cases=[[[1],[2],[1,2,1,2],[2,2,1]],[[1],[2],[3],[1,3,2,3,1],[2,2,1]]];
for(let z=0;z<cases.length;z++){
 const gen=cases[z],k=z+2;
 function rec(rem,t=[]){test(t,k);if(t.length===5)return;
  for(const a of gen)if(a.length<=rem){t.push(a);rec(rem-a.length,t);t.pop();}
 }rec(10);
}
console.log({wordChecks,criterion,positivity,complements,geometry,counts});