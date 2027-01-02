// Exact finite-field diagnostic for leading-jet obstruction.
// Truncated polynomial linear membership test, independent of interval proof.
let cases=0,reductions=0;
const assert=x=>{if(!x)throw Error("failed")};
const key=(x,y)=>x+":"+y,deg=k=>k.split(":").map(Number).reduce((x,y)=>x+y,0);
function add(a,b,p,c=1){let r=new Map(a);for(let [k,v] of b){let w=((r.get(k)||0)+c*v)%p;if(w<0)w+=p;if(w)r.set(k,w);else r.delete(k)}return r}
function mul(a,b,p,N){let r=new Map();for(let [k,v] of a)for(let [l,w] of b){let [x,y]=k.split(":").map(Number),[u,t]=l.split(":").map(Number);if(x+y+u+t<=N)r=add(r,new Map([[key(x+u,y+t),v*w]]),p)}return r}
function shift(a,u,v,N){let r=new Map();for(let [k,w] of a){let [x,y]=k.split(":").map(Number);if(x+y+u+v<=N)r.set(key(x+u,y+v),w)}return r}
function pivot(a){let ks=[...a.keys()];ks.sort((k,l)=>deg(k)-deg(l)||Number(k.split(":")[0])-Number(l.split(":")[0]));return ks[0]}
function inv(x,p){for(let j=1;j<p;j++)if(x*j%p===1)return j;throw Error("inverse")}
function reduce(a,basis,p){while(a.size){let k=pivot(a),b=basis.get(k);if(!b)return a;a=add(a,b,p,-a.get(k));reductions++}return a}
for(let p of [2,3,5,7,11])for(let H=1;H<=7;H++)for(let offset=0;offset<3;offset++){
 let q=2*H+3+offset,d=2*q,N=2*d+(p===2?2*H:H);
 let a=new Map([[key(d,0),1]]),c=new Map([[key(0,d),1]]),b0=new Map([[key(q,q),1]]);
 let z=new Map([[key(H+1,d-1),1]]),b=add(b0,z,p),gens=[a,b,c];
 let r=add(mul(b,b,p,N),mul(a,c,p,N),p,-1);assert(r.size>0);assert(Math.min(...[...r.keys()].map(deg))===N);
 let basis=new Map();
 for(let i=0;i<3;i++)for(let j=i;j<3;j++){
  let g=mul(gens[i],gens[j],p,N);
  for(let t=1;t<=N-2*d;t++)for(let u=0;u<=t;u++){
   let v=reduce(shift(g,u,t-u,N),basis,p);if(v.size){let k=pivot(v),c0=inv(v.get(k),p),w=new Map([...v].map(([k,a])=>[k,a*c0%p]));basis.set(k,w)}
  }
 }
 assert(reduce(r,basis,p).size>0); // r not in m I^2 even modulo m^(N+1)
 assert(add(mul(b0,b0,p,N),mul(a,c,p,N),p,-1).size===0);
 cases++;
}
console.log("PASS",cases,"exact finite-field truncated membership/nonmembership cases;",reductions,"Gaussian reductions; diagnostic only.");

