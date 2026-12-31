// Independent degree-by-degree scaled-coefficient logarithm verification.
const words=[[""]];for(let n=1;n<=4;n++)words.push(words[n-1].flatMap(w=>["0","1","2","3"].map(i=>w+i)));
const choose=[[1],[1,1],[1,2,1],[1,3,3,1],[1,4,6,4,1]].map(a=>a.map(BigInt));
let comparisons=0,gram=0,fixtures=0;
function run(p){const M=new Map([["",1n]]),weights=p.concat(1n-p.reduce((a,b)=>a+b,0n));
 for(let n=1;n<=4;n++){
  const logs=new Map(words[n].map(w=>[w,0n]));
  for(let i=0;i<5;i++){
   const P=new Map();
   for(let d=1;d<=n;d++)for(const w of words[d])P.set(w,(M.get(w)||0n)-(w[0]==String(i)?BigInt(d)*M.get(w.slice(1)):0n));
   let pow=P;
   for(let k=1;k<=n;k++){
    const factor=12n/BigInt(k)*(k%2?1n:-1n)*weights[i];
    for(const w of words[n])logs.set(w,logs.get(w)+factor*(pow.get(w)||0n));
    if(k<n){let next=new Map;for(let d=k+1;d<=n;d++)for(const w of words[d]){let v=0n;for(let j=k;j<d;j++)v+=choose[d][j]*(pow.get(w.slice(0,j))||0n)*P.get(w.slice(j));next.set(w,v)}pow=next;}
   }
  }
  for(const w of words[n]){const v=logs.get(w);if(v%12n)throw Error("nonintegral");M.set(w,-v/12n);}
 }
 function rise(x,k){let a=1n;for(let j=0;j<k;j++)a*=x+BigInt(j);return a;}
 for(let n=1;n<=4;n++)for(const w of words[n]){
  const counts=p.map((_,i)=>Array.from(w).filter(x=>x==String(i)).length),types=counts.filter(Boolean).sort((a,b)=>b-a).join(","),i=counts.findIndex(x=>x===2);let want;
  if(n===4&&types==="2,2"){let a=p[+w[0]],b=p[+Array.from(w).find(x=>x!==w[0])];want=a*b*(w[0]===w[1]?(1n+a+b+a*b):w[0]===w[2]?(2n*a+2n*b+a*b):(2n+a*b));}
  else if(n===4&&types==="2,1,1"){let pos=Array.from(w).map((x,j)=>x==String(i)?j:-1).filter(j=>j>=0).join("");let e=["01","23"].includes(pos)?1n:["02","13"].includes(pos)?2n:0n;want=p[i]*(p[i]+e)*p.filter((_,j)=>counts[j]===1).reduce((a,b)=>a*b,1n);}
  else want=counts.reduce((a,k,i)=>a*rise(p[i],k),1n);
  if(M.get(w)!==want)throw Error("word "+w+" "+p+" "+M.get(w)+" "+want);comparisons++;
 }
 const edges=[];for(let i=0;i<4;i++)for(let j=i+1;j<4;j++)edges.push([i,j]);
 for(let [i,j] of edges)for(let [k,l] of edges){
  let actual=M.get(""+j+i+k+l)-M.get(""+j+i+l+k)-M.get(""+i+j+k+l)+M.get(""+i+j+l+k);
  let want=0n;if(i===k&&j===l)want=4n*p[i]*p[j]*(1n-p[i]-p[j]);
  else{const union=new Set([i,j,k,l]);if(union.size===3){let prod=4n;for(let x of union)prod*=p[x];want=prod*(i===k||j===l?-1n:1n);}}
  if(actual!==want)throw Error("Gram "+i+j+k+l+" "+p+" "+actual+" "+want);gram++;
 }
 fixtures++;
}
for(let a=0n;a<=4n;a++)for(let b=0n;b<=4n;b++)for(let c=0n;c<=4n;c++)for(let d=0n;d<=4n;d++)run([a,b,c,d]);
console.log({fixtures,comparisons,gram,status:"PASS"});