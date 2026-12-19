"use strict";
// Run: node check-shifted-bound.cjs
const gcd=(a,b)=>b?gcd(b,a%b):a;
function run(){
 let sets=0,orderChecks=0,cells=0,strictlyBeforeDisjointFringes=0;
 function test(p,b) {
  if([...p,b].reduce(gcd)!==1)return;
  const gen=[...p,b], rev=[...p.map(x=>b-x),b], maxH=b+2, N=maxH*b;
  // Shortest shifted Apéry transport by a residue Dijkstra calculation.
  const w=Array(b).fill(Infinity), len=Array(b).fill(0), seen=Array(b).fill(false);
  w[0]=0;
  for(let j=0;j<b;j++){
   let u=-1;
   for(let i=0;i<b;i++)if(!seen[i]&&(u<0||w[i]<w[u]))u=i;
   if(!Number.isFinite(w[u]))throw Error("not primitive");
   seen[u]=true;
   for(const x of p){
    const v=(u+x)%b,n=w[u]+x+b;
    if(n<w[v]){w[v]=n;len[v]=len[u]+1;}
   }
  }
  const W=Math.max(...w);
  const min=new Int16Array(N+1);min.fill(N+1);min[0]=0;
  for(let n=1;n<=N;n++)for(const a of gen)if(n>=a)min[n]=Math.min(min[n],1+min[n-a]);
  const top=new Uint8Array(N+1);top[0]=1;
  for(let n=1;n<=N;n++)for(const a of rev)if(n>=a&&top[n-a]){top[n]=1;break;}
  let fm=0,fp=0;for(let n=0;n<=N;n++){if(min[n]>N)fm=n;if(!top[n])fp=n;}
  for(let h=0;h<=maxH;h++){
   const holes=Array(b).fill(0);let exact=h*b>=fm&&h*b>=fp;
   for(let n=0;n<=h*b;n++){
    const missing=min[n]>h; if(missing)holes[n%b]++;
    if((min[n]>N&&!top[h*b-n])||(missing!==(min[n]>N||!top[h*b-n])))exact=false;
   }
   if(holes.some((n,j)=>n>len[j])||holes.reduce((a,b)=>a+b,0)>W)throw Error("shifted bound failed");
   if(!exact)strictlyBeforeDisjointFringes++;
   orderChecks++;cells+=h*b+1;
  }
  sets++;
 }
 function choose(j,b,p=[]){if(!j)return test(p,b);for(let a=(p.at(-1)||0)+1;a<=b-j;a++)choose(j-1,b,[...p,a]);}
 for(let b=3;b<=21;b++)choose(2,b);
 for(let b=4;b<=16;b++)choose(3,b);
 for(let b=5;b<=12;b++)choose(4,b);
 return {sets,orderChecks,cells,strictlyBeforeDisjointFringes};
}
console.log(run());
