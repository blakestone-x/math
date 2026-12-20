"use strict";
let checked=0,examples=0;
for(let s=4;s<=36;s+=2){
 const p=2*s+1,inf=p,k=p+1,colors=[...Array(2*s-1).keys(),s-1],e=[];
 const mod=x=>(x%p+p)%p;
 for(let c=0;c<colors.length;c++){
  const a=colors[c];e.push([inf,a,c]);
  for(let i=1;i<=s;i++)e.push([mod(a+i),mod(a-i),c]);
 }
 const counts=new Map(),deg=Array(k).fill(0);
 for(const [u,v] of e){
  ++deg[u];++deg[v];
  const q=[u,v].sort((a,b)=>a-b).join(":");counts.set(q,(counts.get(q)||0)+1);
 }
 if(deg.some(d=>d!==2*s)||Math.max(...counts.values())!==2)throw Error("port degree or multiplicity");
 const adj=Array.from({length:k},()=>[]);e.forEach(([u,v],i)=>{adj[u].push(i);adj[v].push(i)});
 const used=new Set(),stack=[[inf,-1]],order=[];
 while(stack.length){
  const [v]=stack.at(-1);
  while(adj[v].length&&used.has(adj[v].at(-1)))adj[v].pop();
  if(!adj[v].length)order.push(stack.pop());
  else{const i=adj[v].pop();used.add(i);const [u,w]=e[i];stack.push([u===v?w:u,i]);}
 }
 order.reverse();if(order.length!==e.length+1)throw Error("Euler");
 const word=[order[0][0]],marks=[],seen=new Set();
 for(let j=1;j<order.length;j++){
  const [v,i]=order[j],u=order[j-1][0],[a,b,c]=e[i],l=k+c;
  if(!((a===u&&b===v)||(a===v&&b===u)))throw Error("Euler traversal");
  for(const w of [u,v]){const q=l+":"+w;if(seen.has(q))throw Error("duplicate quotient edge");seen.add(q);}
  if((c<2*s-1&&(a===inf||b===inf))||
     (c===2*s-1&&Math.min(a,b)===2*s-1&&Math.max(a,b)===2*s))marks.push(word.length);
  word.push(l,v);
 }
 if(marks.length!==2*s||seen.size!==2*s*k||word[0]!==word.at(-1))throw Error("quotient counts");
 const occurrence=Array(k+2*s).fill(0);word.forEach(u=>++occurrence[u]);
 if(occurrence.some((d,u)=>d!==(u>=k||u===inf?s+1:s)))throw Error("label parity");
 const adjSplit=[],M=new Map(marks.map((v,i)=>[v,k+2*s+i]));
 for(let i=0;i<word.length-1;i++)adjSplit.push([M.get(i)??word[i],M.get(i+1)??word[i+1],1-Number(M.has(i))-Number(M.has(i+1))]);
 for(const [i,v] of M)adjSplit.push([v,word[i],1]);
 const par=Array.from({length:k+4*s},(_,i)=>i);
 const find=a=>a===par[a]?a:par[a]=find(par[a]);
 for(const [u,v,w] of adjSplit)if(w===0){const a=find(u),b=find(v);if(a===b)throw Error("zero cycle");par[a]=b;}
 const ep=new Set();let pairs=0;
 for(const [u,v,w] of adjSplit)if(w===1){
  const a=find(u),b=find(v);if(a===b)throw Error("girth one");
  const q=[a,b].sort((x,y)=>x-y).join(":");if(ep.has(q))pairs++;ep.add(q);
 }
 if(!pairs)throw Error("girth greater than two");
 checked+=e.length;++examples;
}
if(examples!==17||checked!==17544)throw Error("unexpected totals");
console.log({examples,checked});
