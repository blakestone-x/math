// Exact rational replay for connected cubic two-block Glauber witness.
const gcd=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b){let t=a%b;a=b;b=t}return a};
const R=(a,b=1n)=>{a=BigInt(a);b=BigInt(b);if(b<0){a=-a;b=-b}let g=gcd(a,b);return [a/g,b/g]};
const add=(x,y)=>R(x[0]*y[1]+y[0]*x[1],x[1]*y[1]);const neg=x=>[-x[0],x[1]];
const sub=(x,y)=>add(x,neg(y));const mul=(x,y)=>R(x[0]*y[0],x[1]*y[1]);const div=(x,y)=>R(x[0]*y[1],x[1]*y[0]);
const cmp=(x,y)=>{let z=x[0]*y[1]-x[1]*y[0];return z<0n?-1:z>0n?1:0};
const pow=(x,n)=>n>=0?R(x[0]**BigInt(n),x[1]**BigInt(n)):R(x[1]**BigInt(-n),x[0]**BigInt(-n));
const sum=a=>a.reduce(add,R(0));
const E=[0,0,1,1,30,30,31,31];
const edges=[[0,1],[0,2],[0,3],[1,2],[1,3],[2,4],[3,5],[4,6],[4,7],[5,6],[5,7],[6,7]];
const N=E.map((_,i)=>edges.filter(e=>e.includes(i)).map(e=>e[0]===i?e[1]:e[0]));
if(N.some(n=>n.length!==3))throw Error("degree");
const q=[R(10001,10000),R(11,10),R(10)];
const w=E.map(e=>pow(q[0],-e)),Z=sum(w);
let p=w.map(x=>div(x,Z)),activities=[];
for(let k=1;k<=2;k++){
 let next=p.slice(), a=R(0);
 for(let i=0;i<8;i++)for(let j of N[i]){
  let flux=div(p[i],mul(R(3),add(R(1),pow(q[k],E[j]-E[i]))));
  next[i]=sub(next[i],flux);next[j]=add(next[j],flux);a=add(a,flux);
 }
 if(cmp(sum(next),R(1))!==0||next.some(x=>cmp(x,R(0))<0))throw Error("invalid law");
 activities.push(a);p=next;
}
if(cmp(activities[1],R(1,2))<=0||cmp(sum(activities),R(1))<=0)throw Error("conjecture not violated");
console.log({step1Gt49over100:cmp(activities[0],R(49,100))>0,step2Gt505over1000:cmp(activities[1],R(505,1000))>0,averageGt502over1000:cmp(sum(activities),R(1004,1000))>0,exactNumeratorDigits:activities.map(x=>String(x[0]).length),approx:activities.map(x=>Number(x[0]*1000000n/x[1])/1e6)});