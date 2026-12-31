"use strict";
const assert=(x,m)=>{if(!x)throw Error(m)};
const mod=(a,m)=>((a%m)+m)%m;
function gcd(a,b){return b?gcd(b,a%b):Math.abs(a)}
const models=[
 {a:[2],v:[1],T:1,constant:[]}, // 2^(e-1), transient first odd value
 {a:[-8,6],v:[3,10],T:1,constant:[]}, // 2^(e-1)+2*4^(e-1)
 {a:[4,0],v:[0,8],T:2,constant:[1]}, // 2^e+(-2)^e
 {a:[1,1],v:[1,1],T:1,constant:[]}, // Fibonacci
 {a:[-1],v:[1],T:2,constant:[1,2]},
 {a:[1],v:[0],T:1,constant:[1]},
];
function step(s,a,R){return s.slice(1).concat(mod(a.reduce((z,x,i)=>z+x*s[i],0),R))}
function labels(f,R){const z=[];let start=f.v.map(x=>mod(x,R));for(let b=1;b<=f.T;b++){
 let s=start,seen=new Map(),rows=[];while(!seen.has(s.join(","))){seen.set(s.join(","),rows.length);rows.push(s[0]);for(let j=0;j<f.T;j++)s=step(s,f.a,R)}
 let cut=seen.get(s.join(","));for(let k=0;k<rows.length;k++)z.push({e:b+k*f.T,v:rows[k],inf:k>=cut||f.constant.includes(b),active:k>=cut&&!f.constant.includes(b)});
 start=step(start,f.a,R)
 }return z}
function direct(f,R,N){let s=f.v.map(x=>mod(x,R)),z=[];for(let e=1;e<=N;e++){z.push(s[0]);s=step(s,f.a,R)}return z}
let tests=0,pairTests=0,detPrimes=0,detRegular=0,windows=0,hist=[0,0,0];
for(const R of [1,2,3,5,6,7,10,14,15,21,30])for(const f of models)for(const g of models){
 let a=labels(f,R),b=labels(g,R);for(const e of [false,true])for(const [c,d] of [[1,0],[0,1],[1,1],[1,-1],[-2,3]])for(let y=0;y<R;y++){
  let z=0;for(const i of a)for(const j of b){if(e&&!i.inf&&!j.inf&&i.e===j.e)continue;if(gcd(y-c*i.v-d*j.v,R)!==1)continue;z=Math.max(z,c&&i.active||d&&j.active?2:1)}
  // Independently enumerate actual exponents; use two complete cycles after each label list.
  let N=2*Math.max(...a.map(x=>x.e),...b.map(x=>x.e))+2;
  const aa=direct(f,R,N),bb=direct(g,R,N);
  // active status independently inferred by matching branch states against later repeats.
  function status(f,R,N){let s=f.v.map(x=>mod(x,R)),state=[];for(let k=0;k<N;k++){state.push(s.join(","));s=step(s,f.a,R)}let next=new Map(),t=[];for(let k=N-1;k>=0;k--){let b=k%f.T+1,key=b+":"+state[k];t[k]=!f.constant.includes(b)&&next.has(key);next.set(key,k)}return t}
  const sa=status(f,R,N),sb=status(g,R,N);let zz=0;
  outer:for(let i=0;i<N;i++)for(let j=0;j<N;j++){pairTests++;if(e&&i===j)continue;if(gcd(y-c*aa[i]-d*bb[j],R)!==1)continue;zz=Math.max(zz,c&&sa[i]||d&&sb[j]?2:1);if(zz===2)break outer}
  assert(z===zz,"finite labels vs direct");hist[z]++;tests++;
 }
}
function pow(a,e,q){let v=1;while(e){if(e%2)v=v*a%q;a=a*a%q;e=Math.floor(e/2)}return v}
function prime(q){if(q<2)return false;for(let d=2;d*d<=q;d++)if(q%d===0)return false;return true}
for(let q=5;q<=600;q++)if(prime(q)){detPrimes++;let W=1;while((W+1)**4<=q)W++;
 let regular=true;for(let i=1;i<=W;i++)for(let j=i+1;j<=W;j++){const d=(pow(2,i,q)-1)*(pow(3,j,q)-1)-(pow(3,i,q)-1)*(pow(2,j,q)-1);if(mod(d,q)===0)regular=false}
 if(!regular)continue;detRegular++;for(let k=0;k<2*q;k++){const seen=new Map();for(let l=0;l<=W;l++){let v=(pow(2,k+l,q)+pow(3,k+l,q))%q;seen.set(v,(seen.get(v)||0)+1)}assert([...seen.values()].every(c=>c<=2),"short-window determinant");windows++}
}
console.log(JSON.stringify({tests,pairTests,hist,detPrimes,detRegular,windows,status:"PASS"}));
