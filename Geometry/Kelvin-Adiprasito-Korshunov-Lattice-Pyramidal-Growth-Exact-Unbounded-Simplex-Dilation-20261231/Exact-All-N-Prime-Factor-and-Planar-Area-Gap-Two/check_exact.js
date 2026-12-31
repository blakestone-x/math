'use strict';
const assert=(x,msg)=>{if(!x)throw Error(msg)};
const gcd=(a,b)=>{while(b){let z=a%b;a=b;b=z}return Math.abs(a)};
const leastPrime=n=>{for(let p=2;p*p<=n;p++)if(n%p===0)return p;return n};
const cross=(a,b,c)=> (b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0]);
const key=p=>p.join(',');
function hull(P){P=[...new Map(P.map(p=>[key(p),p])).values()].sort((a,b)=>a[0]-b[0]||a[1]-b[1]);const side=P=>{let H=[];for(let p of P){while(H.length>1&&cross(H.at(-2),H.at(-1),p)<=0)H.pop();H.push(p)}return H};let L=side(P),U=side(P.slice().reverse());return L.slice(0,-1).concat(U.slice(0,-1));}
function area(H){return Math.abs(H.reduce((s,p,i)=>s+p[0]*H[(i+1)%H.length][1]-p[1]*H[(i+1)%H.length][0],0))}
function attach(H,p){let v=H.reduce((s,a,i)=>s+Number(cross(a,H[(i+1)%H.length],p)<0),0);assert(v===1,'one facet '+v);return hull(H.concat([p]))}
const scale=(a,k)=>a.map(x=>x*k), add=(a,b)=>[a[0]+b[0],a[1]+b[1]], eq=(A,B)=>A.map(key).sort().join(';')===B.map(key).sort().join(';');
let families=0,boundaryPairs=0,supportingPairs=0,primitive=0,chains=0,attachments=0,byType=[0,0,0],primeCases=0;
for(let N=1;N<=300;N++){
 const p=leastPrime(N+2),h=p-1,k=(N+2)*h/p,k0=k-1;
 families++;
 // monotonicity in k retains every lower-order support-crossing pair.
 for(let i=1;i<=k0;i++)for(let j=1;j<=k0;j++){
   boundaryPairs++;
   if(k0*(i+j)<(N+2)*i*j)continue;
   supportingPairs++;
   assert(gcd(i+j,Math.abs((N+1)*j-i))===1,'nonprimitive lower chord');
   primitive++;
 }
 let A=[N-1,1],B=[1,-1],P=[-1,0],O=[0,0],U=add(A,scale(P,k-1)),V=add(scale(B,h),scale(P,k-h));
 assert(cross(O,U,V)===0 && U[0]*V[0]+U[1]*V[1]<0,'opposite boundary');
 let models=[[O,A,B],[O,A,add(A,B),B],[O,A,add(scale(A,2),B),add(A,scale(B,2)),B]];
 for(let t=0;t<models.length;t++){
   let original=hull(models[t]), target0=hull(original.concat([P]));
   assert(area(target0)-area(original)===2,'area gap '+t);
   let H=hull(original.map(x=>scale(x,k))), target=hull(target0.map(x=>scale(x,k)));
   H=attach(H,U);attachments++;
   if(h<k){H=attach(H,V);attachments++;}else{assert(eq([V],[scale(B,k)]),'prime V');}
   H=attach(H,scale(P,k));attachments++;
   assert(eq(H,target),'target');
   chains++;byType[t]++;
 }
 if(p===N+2)primeCases++;
}
console.log(JSON.stringify({families,boundaryPairs,supportingPairs,primitive,chains,attachments,byType,primeCases,pass:true}));

