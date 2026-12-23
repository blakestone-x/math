// Exact independent-integer sanity replay of Q1 battery construction.
// All physical quantities scaled by R(R-1), lambda_in=1, lambda_out=1/R.
function make(lists, target) {
 lists = lists.map(xs=>[...new Set(xs)].sort((a,b)=>a-b).map(BigInt));
 let p=lists.length,M=lists.reduce((s,x)=>s+x.length,0),L=M+3,tau=L+M+1;
 let min=lists.reduce((s,x)=>s+x[0],0n),max=lists.reduce((s,x)=>s+x.at(-1),0n);
 if(target<min||target>max)return null;
 let V=BigInt(target)-min;
 let R=2n;for(let x of lists) for(let j=1;j<x.length;j++) if(x[j]-x[j-1]>R)R=x[j]-x[j-1];
 let S=R*(R-1n), A=R*BigInt(M+p+1)*S, b0=4n*A, bc=8n*A;
 let forecast=Array(tau).fill(0n),r=[],P0=0n,Q0=0n,first=1;
 for(let i=0;i<p;i++){
  r.push(first);
  for(let j=0;j<lists[i].length;j++){
   let delta=j+1<lists[i].length?lists[i][j+1]-lists[i][j]:1n;
   let f=R*(R-delta); // scaled f
   forecast[first+j-1]=BigInt(i)*S+f; 
   forecast[L+first+j-1]=BigInt(p-i-1)*S+f;
   P0+=R*(f-S); Q0+=f;
  }
  first+=lists[i].length;
 }
 let drains=[(b0+P0+V*S)/R-BigInt(p)*S,(bc-b0)/R-BigInt(p)*S,(b0+Q0-V*S)/R];
 if(drains.some(x=>x<=0n))throw Error("positive drains");
 forecast[M+1]=BigInt(p)*S+bc;
 return {lists,p,M,L,tau,S,R,b0,bc,forecast,r,drains};
}
function feasible(I, choices) {
 let {p,M,L,tau,S,R,b0,bc,forecast,r,drains}=I, B=b0;
 let starts=choices.map((j,i)=>r[i]+j);
 for(let t=1;t<=tau;t++){
  let E=0n; for(let s of starts)if(s<=t&&t<s+L)E+=S;
  if(t===M+1)E+=drains[0];if(t===M+3)E+=drains[1];if(t===tau)E+=drains[2];
  let d=forecast[t-1]-E,N=d>=0n?d:R*d;
  B=B+(N<=bc?N:bc);if(B>bc)B=bc;if(B<0n)return false;
 }
 return true;
}
let seed=127n;function rnd(n){seed=(seed*1664525n+1013904223n)&((1n<<32n)-1n);return Number(seed%BigInt(n))}
let checks=0,yes=0,instances=0;
for(let z=0;z<300;z++){
 let p=1+rnd(5),lists=Array.from({length:p},()=>[...new Set(Array.from({length:1+rnd(4)},()=>1+rnd(15)))].sort((a,b)=>a-b));
 let min=lists.reduce((s,x)=>s+x[0],0),max=lists.reduce((s,x)=>s+x.at(-1),0);
 for(let v=min;v<=max;v++){
  const I=make(lists,BigInt(v)); instances++;
  function rec(ch){
   if(ch.length===p){
    checks++; let expect=ch.reduce((s,j,i)=>s+lists[i][j],0)===v,got=feasible(I,ch);
    if(expect!==got)throw Error(JSON.stringify({lists,v,ch,expect,got}));if(got)yes++;return;
   }
   for(let j=0;j<lists[ch.length].length;j++)rec([...ch,j]);
  } rec([]);
 }
}
console.log({instances,checks,yes});
