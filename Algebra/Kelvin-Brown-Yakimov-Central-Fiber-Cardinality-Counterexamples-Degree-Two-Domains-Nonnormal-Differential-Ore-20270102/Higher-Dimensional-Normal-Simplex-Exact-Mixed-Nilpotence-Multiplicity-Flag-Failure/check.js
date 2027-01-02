// Exact bounded diagnostics for normal common-simplex mixed fiber cones.
// Dependency-free Node; integer arithmetic on bounded inputs.
const assert=(v,m)=>{if(!v)throw Error(m)};
const gcd=(a,b)=>b?gcd(b,a%b):a,lcm=(a,b)=>a/gcd(a,b)*b;
const sum=a=>a.reduce((s,x)=>s+x,0),prod=a=>a.reduce((s,x)=>s*x,1),dot=(a,b)=>sum(a.map((x,i)=>x*b[i]));
function subsets(d){return Array.from({length:(1<<d)-1},(_,i)=>Array.from({length:d},(_,j)=>j).filter(j=>((i+1)>>j)&1))}
function comps(n,h){if(h===1)return [[n]];return Array.from({length:n+1},(_,i)=>comps(n-i,h-1).map(b=>[i,...b])).flat()}
function family(a,ss){
 let d=a.length,L=a.reduce(lcm),w=a.map(x=>L/x),E=subsets(d);
 let data=E.map(E=>({E,g:E.map(i=>w[i]).reduce(gcd),m:Math.min(...E.map(i=>w[i]))}));
 let N=Math.max(...data.map(x=>x.m/x.g)),e=prod(a)/Math.max(...a)*sum(comps(d-1,ss.length).map(b=>prod(b.map((n,i)=>ss[i]**n))));
 assert(data.every(x=>x.m/x.g===x.E.map(i=>a[i]).reduce(lcm)/Math.max(...x.E.map(i=>a[i]))),"support gcd/lcm");
 assert(N<=e,"multiplicity bound");return{a,ss,d,L,w,data,N,e}
}
let seed=0x32541a77;function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
let count={families:0,supportFormulas:0,mixedDecompositions:0,greedyResidualCases:0,exactResidualSplits:0,extremalWitnesses:0,extremalPowerChecks:0,hilbertFamilies:0,hilbertDegrees:0,multiplicityChecks:0,nilProductChecks:0};
function decompose(F,b,u){
 let {a,w,L,ss}=F,groups=b.flatMap((n,i)=>Array(n).fill(ss[i])),q=u.map((x,i)=>Math.floor(x/a[i])),r=u.map((x,i)=>x%a[i]),parts=[];
 for(let g of groups.slice(0,-1)){let p=a.map(()=>0);for(let i=0;i<a.length;i++){let k=Math.min(g,q[i]);q[i]-=k;p[i]+=k*a[i];g-=k}assert(g===0,"pure groups");parts.push(p)}
 parts.push(q.map((x,i)=>x*a[i]+r[i]));
 assert(parts.every((p,j)=>dot(w,p)>=groups[j]*L),"mixed thresholds");
 assert(u.every((x,i)=>x===sum(parts.map(p=>p[i]))),"mixed factorization exact");count.mixedDecompositions++;
}
function witness(F){
 let {data,N,w,L,ss,d}=F;if(N===1)return;
 let {E,g,m}=data.find(a=>a.m/a.g===N),ww=E.map(i=>w[i]/g),H=L*ss[0]/g,shift=sum(ww);
 let cap=H*30+1,prev=new Int32Array(cap+1).fill(-1);prev[0]=0;
 for(let n=1;n<=cap;n++)for(let j=0;j<ww.length;j++)if(n>=ww[j]&&prev[n-ww[j]]>=0){prev[n]=j;break}
 let n=1;while(n*H+1-shift<0||prev[n*H+1-shift]<0){n++;assert(n<=30,"witness cap")}
 let k=n*H+1-shift,u=Array(d).fill(0);for(let i of E)u[i]=1;while(k){let j=prev[k];u[E[j]]++;k-=ww[j]}
 assert(dot(w,u)===n*L*ss[0]+g,"exact primitive excess");
 for(let q=1;q<=N;q++){assert((dot(w,u.map(x=>q*x))-q*n*L*ss[0]<m)===(q<N),"exact witness powers");count.extremalPowerChecks++}
 count.extremalWitnesses++;
}
for(let t=0;t<350;t++){
 let d=2+rnd(4),a=Array.from({length:d},()=>1+rnd(8)),h=1+rnd(3),g=a.filter(x=>x>1).length,ss=Array.from({length:h},()=>Math.max(1,g-1)+rnd(3)),F=family(a,ss);
 count.families++;count.supportFormulas+=F.data.length;witness(F);
 for(let j=0;j<30;j++){
  let b=ss.map(()=>rnd(4));if(sum(b)===0)b[0]=1;
  let u=a.map(x=>rnd(x*(sum(b)*Math.max(...ss)+2)));
  while(dot(F.w,u)<F.L*dot(ss,b))u[rnd(d)]++;
  decompose(F,b,u)
 }
 // Product of individually surviving positive-excess formal classes from support witnesses.
 let labels=F.data.filter(e=>e.m>e.g);
 if(labels.length)for(let trial=0;trial<10;trial++){
  let factors=Array.from({length:F.N},()=>labels[rnd(labels.length)]),E=[...new Set(factors.flatMap(x=>x.E))],gE=E.map(i=>F.w[i]).reduce(gcd),mE=Math.min(...E.map(i=>F.w[i]));
  let excess=sum(factors.map(x=>x.g));assert(excess>=F.N*gE&&excess>=mE,"mixed nil product bound");count.nilProductChecks++;
 }
}
// Special s=1 weight-one normal family: exhaust every residual triple with weight≥2L.
for(let a=2;a<=14;a++)for(let M=1;M<=3;M++){
 let L=a*(a+1)*M,wx=(a+1)*M,wy=a*M;
 for(let x=0;x<a;x++)for(let y=0;y<=a;y++)for(let z=0;z<L;z++){
  count.greedyResidualCases++;if(wx*x+wy*y+z<2*L)continue;
  assert(z>=wx+wy&&wx*x+wy*y>L,"residual budget");
  let X=x,Y=y,t=0;while(X&&t+wx<=L){t+=wx;X--}if(X===0)while(Y&&t+wy<=L){t+=wy;Y--}
  assert(L-t<Math.max(wx,wy)&&L-t<=z,"weight-one fill");
  let rem=wx*X+wy*Y+z-(L-t);assert(rem>=L,"second group");count.exactResidualSplits++;
 }
 for(let d=3;d<=5;d++){let F=family([...Array(d-3).fill(1),a,a+1,L],[1]);assert(F.N===a&&Math.min(...F.w)===1,"fixed thickness");if(d>=4)assert(Math.min(...F.a)===1,"fixed order");witness(F)}
}
// Hilbert function exact weighted-slab counts via independent integer coin-change DP.
function hilbert(F,nmax){
 let {a,w,L,ss,d,data}=F,cap=nmax*L*Math.max(...ss)+Math.max(...w);
 let tables=data.map(({E,m})=>{let dp=new Float64Array(cap+1);dp[0]=1;for(let i of E)for(let t=w[i];t<=cap;t++)dp[t]+=dp[t-w[i]];
 return{dp,m,shift:sum(E.map(i=>w[i]))}});
 let f=n=>sum(comps(n,ss.length).map(b=>{let H=L*dot(ss,b);return sum(tables.map(({dp,m,shift})=>sum(Array.from({length:m},(_,e)=>H+e-shift>=0?dp[H+e-shift]:0))))}));
 let D=d+ss.length-2,values=Array.from({length:D+5},(_,i)=>f(i+1));count.hilbertDegrees+=values.length;let v=values.slice();
 for(let k=0;k<D;k++)v=v.slice(1).map((x,i)=>x-v[i]);
 // H(n) is polynomial on multiples of L once all negative shifts are cleared; last differences stable.
 assert(v.at(-1)===F.e&&v.at(-2)===F.e,"exact leading multiplicity");count.multiplicityChecks+=2;count.hilbertFamilies++;
}
for(let t=0;t<60;t++){let d=2+rnd(3),a=Array.from({length:d},()=>1+rnd(5)),h=1+rnd(2),g=a.filter(x=>x>1).length,ss=Array.from({length:h},()=>Math.max(1,g-1)+rnd(2)),F=family(a,ss);hilbert(F, d+h+5)}
console.log(JSON.stringify(count,null,2));
