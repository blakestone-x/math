function solve(N, law) {
const A=[[2,0,3],[1,4,1],[0,1,24]],B=[[2,0,7],[0,8,1],[0,1,48]], spec=law==="A"?A:B, denom=BigInt(law==="A"?28:56)**BigInt(N);
const init=Array(N).fill(0), states=[init],index=new Map([[init.join(),0]]),rows=[], drifts=[];
for(let t=0;t<states.length;t++){
 const x=states[t], bins=Array(N+1).fill(0), row=new Map(); let drift=0n;
 function enumerate(i,w){
  if(i===N){
   const out=[];let front=null;
   for(let h=N;h>=0&&out.length<N;h--)if(bins[h]){
    if(front===null)front=h;
    for(let j=0;j<bins[h]&&out.length<N;j++)out.push(h-front);
   }
   if(out.length!==N)throw Error("children");
   const key=out.join();
   if(!index.has(key)){index.set(key,states.length);states.push(out);}
   const k=index.get(key);row.set(k,(row.get(k)??0n)+w);
   drift+=w*BigInt(front===N?1:-1);return;
  }
  for(const [br,da,q] of spec){
   const h=x[i]+N-1;
   bins[h]+=da;bins[h+1]+=br;
   enumerate(i+1,w*BigInt(q));
   bins[h]-=da;bins[h+1]-=br;
  }
 }
 enumerate(0,1n);
 if([...row.values()].reduce((a,b)=>a+b,0n)!==denom)throw Error("numerators");
 rows.push(row);drifts.push(drift);
}
const gcd=(a,b)=>b===0n?(a<0n?-a:a):gcd(b,a%b);
const F=(a,b=1n)=>{if(!b)throw Error("divzero");const g=gcd(a,b)*(b<0n?-1n:1n);return [a/g,b/g];};
const add=(x,y)=>F(x[0]*y[1]+x[1]*y[0],x[1]*y[1]);
const minus=(x,y)=>add(x,[-y[0],y[1]]);
const mul=(x,y)=>F(x[0]*y[0],x[1]*y[1]);
const div=(x,y)=>F(x[0]*y[1],x[1]*y[0]);
const d=states.length;
const M=Array.from({length:d},(_,i)=>Array.from({length:d+1},(_,j)=>F(i===d-1?1n:j===d?0n:(rows[j].get(i)??0n)-(i===j?denom:0n))));
for(let j=0;j<d;j++){
 let i=j;while(i<d&&M[i][j][0]===0n)i++;
 if(i===d)throw Error("singular");
 [M[i],M[j]]=[M[j],M[i]];
 const a=M[j][j];for(let k=j;k<=d;k++)M[j][k]=div(M[j][k],a);
 for(let i=0;i<d;i++)if(i!==j&&M[i][j][0]!==0n){const a=M[i][j];for(let k=j;k<=d;k++)M[i][k]=minus(M[i][k],mul(a,M[j][k]));}
}
const pi=M.map(row=>row[d]);
if(pi.some(x=>x[0]<=0n))throw Error("nonpositive probability");
if(add(pi.reduce(add,F(0n)),F(-1n))[0]!==0n)throw Error("pi norm");
for(let j=0;j<d;j++){const y=pi.map((p,i)=>mul(p,F(rows[i].get(j)??0n,denom))).reduce(add,F(0n));if(minus(y,pi[j])[0]!==0n)throw Error("pi invariance");}
const speed=pi.map((p,i)=>mul(p,F(drifts[i],denom))).reduce(add,F(0n));
return {N,law,d, speed:speed.join("/"), vectors:states.map(x=>x.join(","))};
}
const output=[];for(let i=1;i<=5;i++)for(const law of ["A","B"])output.push(solve(i,law));
console.log(JSON.stringify(output,null,2));