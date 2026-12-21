'use strict';
const assert=require('node:assert/strict');
let st=820174;const rand=n=>{st=(Math.imul(st,1664525)+1013904223)>>>0;return st%n;};
function arithmetic(a,b){return b<a?0n:BigInt(b-a+1)*(BigInt(a)+BigInt(b))/2n;}
function sum(X){return X.reduce((p,x)=>p+BigInt(x),0n);}
function limits(intervals,n){let v=n,total=0n;for(const [a,b] of intervals){const k=Math.min(v,b-a+1);if(k>0)total+=arithmetic(a,a+k-1);v-=k;if(v===0)return total;}assert(false,'prefix too long');}
function makeRuns(n,l,u,H){
 const cover=[...H.map(x=>[x,x]),[l,u]].sort((a,b)=>a[0]-b[0]),runs=[];
 let a=1;for(const [x,y] of cover){if(x>a)runs.push([a,x-1]);a=Math.max(a,y+1);}
 if(a<=n)runs.push([a,n]);return runs;
}
let quotas=0,subsets=0,shifts=0,repairs=0,lowBound=0;
for(let i=0;i<135;i++){
 const c=2+rand(5),K=1+rand(7),h=rand(18),ell=256*c*c,D=2*(K+1)*c+2*ell*c;
 const n=512*c*(h+4*ell*c+4)+rand(70),w=Math.floor(n/(16*c)),t=Math.ceil(n/K)+rand(Math.floor(n/2)),m=n-h;
 const holes=new Set();while(holes.size<h)holes.add(1+rand(n));
 const A=arithmetic(1,n)-sum([...holes]);
 const total=BigInt(2*t-1)*BigInt(m)+2n*A;
 const M=Array(c).fill(total/BigInt(c));M[c-1]+=total-sum(M);
 for(let j=0;j<c-1;j++){const s=BigInt(rand(n));M[j]-=s;M[c-1]+=s;}
 let q=M.map(x=>{let k=x*BigInt(m)/total;if((k-x)%2n!==0n)k--;return k;});
 const short=BigInt(m)-sum(q);assert(short>=0n&&short<2n*BigInt(c)&&short%2n===0n);
 for(let j=0;j<Number(short/2n);j++)q[j]+=2n;
 const s=[];for(let j=0;j<c;j++){
  assert(q[j]>BigInt(2*ell+8*c*D));const err=q[j]*total-M[j]*BigInt(m);
  assert(err>=-2n*total&&err<=2n*total);
  s.push((M[j]-BigInt(2*t-1)*q[j])/2n);assert(M[j]%2n===q[j]%2n);quotas++;
 }
 assert(sum(q)===BigInt(m)&&sum(s)===A);
 let anchor=0;for(let j=1;j<c;j++)if(q[j]>q[anchor])anchor=j;
 const l=Math.floor((n-w)/2)+1,u=l+w-1,mid=(l+u)/2;
 const guards=Array(c).fill(0n);let g=Math.ceil(mid-w/8);
 for(let j=0;j<c;j++)if(j!==anchor)for(let k=0;k<2*ell;k++){while(holes.has(g))g++;assert(g<=mid+w/8);guards[j]+=BigInt(g++);}
 const B=makeRuns(n,l,u,[...holes]),BR=B.map(([a,b])=>[n+1-b,n+1-a]).reverse();
 assert(q[anchor]>=BigInt(w));
 for(let mask=1;mask<(1<<c);mask++){
  if(mask&(1<<anchor))continue;
  let v=0n,S=0n;for(let j=0;j<c;j++)if(mask&(1<<j)){v+=q[j]-BigInt(2*ell);S+=s[j]-guards[j];}
  const low=limits(B,Number(v)),high=v*BigInt(n+1)-limits(BR,Number(v));
  const dev=S*BigInt(m)-v*A;
  assert(dev<=BigInt(D)*BigInt(n)*BigInt(m)&&dev>= -BigInt(D)*BigInt(n)*BigInt(m));
  assert((v*A-low*BigInt(m))*BigInt(8*c)>=v*BigInt(n)*BigInt(m));
  assert((high*BigInt(m)-v*A)*BigInt(8*c)>=v*BigInt(n)*BigInt(m));
  assert(low<=S&&S<=high);subsets++;
 }
}
for(let i=0;i<100;i++){
 const c=2+rand(7),ell=8,w=2048,P=Math.floor(w/4),mid=(w+1)/2;
 const holes=new Set();while(holes.size<20)holes.add(1+rand(w));
 const guards=Array.from({length:c-1},()=>[]);
 let a=Math.ceil(mid-w/8);
 for(const X of guards)for(let j=0;j<2*ell;j++){while(holes.has(a))a++;assert(a<=mid+w/8);X.push(a++);}
 const blocked=new Set([...holes,...guards.flat()]);
 for(const X of guards){
  const target=rand(2*ell*P+1)-ell*P;let left=target,out=0;
  for(let j=0;j<ell;j++){
   const delta=Math.max(-P,Math.min(P,left));left-=delta;
   const tau=X[2*j]+X[2*j+1]+delta;
   let worked=false;
   for(let y=Math.max(1,tau-w);y<Math.min(w+1,(tau+1)/2);y++){
    const z=tau-y;if(z<=y||z>w||blocked.has(y)||blocked.has(z))continue;
    blocked.add(y);blocked.add(z);out+=y+z-X[2*j]-X[2*j+1];worked=true;break;
   }
   assert(worked);shifts++;
  }
  assert(left===0&&out===target);repairs++;
 }
}
for(let c=1;c<=25;c++)for(let j=0;j<30;j++){
 const h=rand(44),t=64*(c+h+1)+rand(1024),n=t*32*c+rand(1000),A=8*(t+1)*(2*t+8*(t+1));
 assert(A<=99*t*t);
 const used=c*Math.ceil((A-1)/n);
 assert(used<=Math.floor(n/2)-h);lowBound++;
}
console.log({quotas,subsets,shifts,repairs,lowBound});