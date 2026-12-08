"use strict";
const phases=[[1,2,3],[1,3,2],[2,1,3],[2,3,1],[3,1,2],[3,2,1]];
const chosen=[5,3,2];
// c0;c1,c2,c3,c4 (powers of (1-x)^-1); d/(1-2x); (e+fx)/P; (g+hx)/P^2.
const pf=[[["-2","4","3","-2","0","0","-5","1","2","-2"],["1","-1","2","-1","0","0","-2","0","1","-1"],["1","-1","2","-1","0","0","-2","0","1","-1"],["0","0","2","-1","0","2","-4","1","1","-1"],["0","0","2","-1","0","2","-4","1","1","-1"],null],[["-1","1","2","-1","0","3","-5","2","1","0"],["0","-2","1","0","0","0","1","-1","0","0"],["0","-1","0","0","0","0","1","0","0","0"],null,["-1","1","2","-1","0","3","-5","2","1","0"],["0","-2","1","0","0","0","1","-1","0","0"]],[["0","2","1","-1","0","0","-3","1","1","0"],["0","0","2","-1","0","0","-2","1","1","0"],null,["0","2","1","-1","0","0","-3","1","1","0"],["0","1","2","-1","0","4","-7","3","1","0"],null]];
const sums=a=>{let t=0n;return a.map(x=>t+=x);};
function chooseTable(n){
 const C=Array.from({length:n+1},()=>Array(n+1).fill(0n));
 for(let i=0;i<=n;i++){C[i][0]=1n;for(let j=1;j<=i;j++)C[i][j]=C[i-1][j]+C[i-1][j-1];}
 return C;
}
// Counts distinct color words satisfying the chosen bad restrictions. An
// earliest embedding takes 1..3 positions per new symbol. Mask 1 forbids 2..1;
// mask 2 forbids 3..2. Each path represents one color word.
function bad(rank,d,M,mask){
 const N=3*M+d,A=Array.from({length:N+1},()=>Array(12).fill(0n)),D=Array(N+1).fill(0n);
 D[0]=1n;
 for(let x=1;x<=3;x++)if(rank[x]<=N)A[rank[x]][(x===2?1:x===3?2:0)*3+x-1]+=1n;
 for(let k=1;k<=N;k++)for(let s=0;s<12;s++){
  const count=A[k][s];if(!count)continue;
  D[k]+=count;
  const seen=Math.floor(s/3),v=s%3+1;
  for(let x=1;x<=3;x++){
   if(x===1&&(seen&1)&&(mask&1)||x===2&&(seen&2)&&(mask&2))continue;
   let gap=rank[x]-rank[v];if(gap<=0)gap+=3;
   const state=(seen|(x===2?1:x===3?2:0))*3+x-1;
   if(k+gap<=N)A[k+gap][state]+=count;
  }
 }
 const pref=sums(D);return Array.from({length:M+1},(_,m)=>pref[3*m+d]);
}
// Count binary canonical words with a possible lift to a 3-color host.
// Runs count positive compositions, and d0 = total length - singleton runs - 1.
function twoRun(rank,d,M,C){
 const N=3*M+d,F=Array(M+1).fill(0n);
 function merged(core,start,end,A,ra,rb,rc,adj,sep){
  function test(left,right,correction){
   return core+Number(start===A&&left<ra)+Number(end===A&&ra<right)
    +Number((end===A?ra:right)>d)+correction;
  }
  let b=Math.min(test(rb,rb,0),test(rc,rc,0));
  if(adj)b=Math.min(b,test(rb,rc,-Number(rb<rc)));
  if(sep)b=Math.min(b,test(rb,rc,Number(rc<ra)-Number(rb<ra)));
  return b;
 }
 for(let a0=1;a0<=2;a0++)for(let a1=1;a1<=2;a1++){
  const e1=Number(a0===1&&a1===1),e2=Number(a0===2&&a1===2);
  for(let s=1;2*s+e1+e2<=N;s++){
   if(a0===1&&a1===2&&s===1)continue; // 1^a 2^b has no descent.
   const r1=s+e1,r2=s+e2;
   for(let a=r1;a+r2<=N;a++)for(let b=r2;a+b<=N;b++){
    const k=a+b,adj1=a>r1,adj2=b>r2;
    const L=merged(k-r1-1,a0,a1,1,rank[1],rank[2],rank[3],adj2,r2>=2);
    const R=merged(k-r2-1,a0,a1,2,rank[3],rank[1],rank[2],adj1,r1>=2);
    const m=Math.min(L,R);
    if(m<0)throw Error("negative period budget");
    if(m<=M)F[m]+=C[a-1][r1-1]*C[b-1][r2-1];
   }
  }
 }
 return sums(F);
}
function lis(rank,d,m){
 let best=0;
 for(let S=1;S<8;S++){
  let count=0,descent=0,last=0;
  for(let x=1;x<=3;x++)if(S&(1<<(x-1))){count++;descent+=Number(last>rank[x]);last=rank[x];}
  const budget=descent+Number(last>d);
  if(budget<=m)best=Math.max(best,m-budget+count);
 }
 return BigInt(best);
}
function scoreCorrection(p,d,M){
 const rank=[];p.forEach((x,i)=>rank[x]=i+1);
 const C=chooseTable(3*M+d),A=bad(rank,d,M,1),B=bad(rank,d,M,2),I=bad(rank,d,M,3),T=twoRun(rank,d,M,C);
 return A.map((x,m)=>-x-B[m]+I[m]+T[m]+lis(rank,d,m));
}
function pfValue(a,m,g,h){
 if(!a)return 0n;
 const row=[BigInt(m===0),1n,BigInt(m+1),BigInt((m+1)*(m+2)/2),BigInt((m+1)*(m+2)*(m+3)/6),
  1n<<BigInt(m),g[m],g[m-1]||0n,h[m],h[m-1]||0n];
 return row.reduce((s,x,j)=>s+x*BigInt(a[j]),0n);
}
const M=24,g=[1n,3n],h=[],cyclicCorrection=[];
for(let i=2;i<=M;i++)g.push(3n*g.at(-1)-g.at(-2));
for(let i=0;i<=M;i++)h.push(g.slice(0,i+1).reduce((s,v,j)=>s+v*g[i-j],0n));
for(let d=0;d<3;d++){
 const data=phases.map(p=>scoreCorrection(p,d,M));
 cyclicCorrection.push(data[chosen[d]]);
 for(let i=0;i<6;i++)for(let m=0;m<=M;m++){
  const a=data[chosen[d]][m]-data[i][m],b=pfValue(pf[d][i],m,g,h);
  if(a!==b)throw Error("phase coefficient mismatch "+[d,i,m,a,b]);
 }
 console.log("verified phase coefficient identities",d);
}
const early=[[],[],[]];
for(let d=0;d<3;d++){
 for(let m=0;m<=5;m++){
  const y=pf[d].map(a=>pfValue(a,m,g,h)),min=y.reduce((a,b)=>a<b?a:b);
  early[d].push(y.map((v,i)=>v===min?phases[i].join(""):"").filter(Boolean).join("/"));
 }
}
console.log("finite winning phases, m=0..5",JSON.stringify(early));

function update(a,i){
 const b=a.slice();b[i]=a.reduce((x,y)=>x+y,1n);
 return b.sort((x,y)=>x<y?-1:x>y?1:0);
}
function D(a){return a.reduce((x,y)=>x+y,1n);}
function pure(n){
 let a=[0n,0n,0n];for(let j=0;j<n;j++)a=update(a,0);return D(a);
}
function bestNoncycle(n){
 let a=[0n,0n,0n],best=0n;
 for(let j=1;j<=n;j++){
  const i=a.findIndex(x=>x>a[0]);
  if(i>=0){
   let b=update(a,i);for(let k=j;k<n;k++)b=update(b,0);
   const value=D(b);if(value>best)best=value;
  }
  a=update(a,0);
 }
 return best;
}
let minimum=null;
for(let n=21;n<72;n++){
 const score=pure(n)+cyclicCorrection[n%3][Math.floor(n/3)],bound=bestNoncycle(n)-1n,gap=score-bound;
 if(gap<=0n)throw Error("finite bridge "+[n,score,bound]);
 if(minimum===null||gap<minimum)minimum=gap;
}
if(minimum!==5061n)throw Error("bridge margin mismatch");
console.log("21..71 noncycling exclusion: minimum margin",minimum.toString());

if(138n**3n<=162n**2n*100n||8n*162n**2n>=21n*100n**2n||
   183n**34n*100n**6n<=21n*41n*138n**40n||183n*41n<=138n*42n)
 throw Error("tail bound constant");
console.log("exact arithmetic of the standalone n>=40 bound verified");
