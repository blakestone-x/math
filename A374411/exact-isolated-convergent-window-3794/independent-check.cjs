// Node.js. Exact tests of the lattice threshold and record-case arc accounting.
// On the first five fixtures, exhaust all k-deletion patterns at N*-1 and N*.
const assert=require("node:assert/strict");
const zero=[0n,0n], phi=[0n,1n], one=[1n,0n];
const add=([a,b],[c,d])=>[a+c,b+d], sub=([a,b],[c,d])=>[a-c,b-d],
mul=(m,[a,b])=>[m*a,m*b];
function sign([a,b]) {
 const x=2n*a+b,y=b;
 if(x===0n) return y===0n?0:y>0n?1:-1;
 if(y===0n || (x>0n)===(y>0n))return x>0n?1:-1;
 return (x*x>5n*y*y?x:y)>0n?1:-1;
}
function slope(prefix){
 let N=phi,D=one;
 for(const d of [...prefix].reverse()) [N,D]=[add(mul(BigInt(d),N),D),N];
 return [N,D];
}
function fixture(q,a,tail,k,exhaust){
 let [N,D]=slope([0,q,a,...tail]); const Q=a*q+1;
 // qθ is just below 1 initially; reflect to make its signed step positive.
 N=sub(D,N);
 const L=sub(mul(BigInt(q),N),mul(BigInt(q-1),D));
 const ell=sub(mul(BigInt(Q-a),D),mul(BigInt(Q),N));
 assert(sign(ell)>0);assert(sign(sub(L,ell))>0);
 const eta=sign(sub(mul(2n,ell),L))>0?ell:sub(L,ell);
 assert(sign(sub(add(mul(BigInt(k+1),eta),mul(BigInt(Math.floor(k/q)),L)),add(mul(BigInt(a),L),ell)))<=0);
 assert.equal(sign(sub(add(mul(BigInt(Q),L),mul(BigInt(q),ell)),D)),0);
 const mod=(x,b)=>{
   let v=x;
   while(sign(v)<0)v=add(v,b);
   while(sign(sub(v,b))>=0)v=sub(v,b);
   return v;
 };
 const phase=(j)=>mod(mul(BigInt(j),N),D);
 const ceil=(h)=>{
   let c=h<0?h:0;while(sign(sub(mul(BigInt(c),L),mul(BigInt(h),ell)))<0)c++;
   return c;
 };
 const m=k-q+2,J=h=>h*Q+q*ceil(h);
 const Ns=Math.max(...Array.from({length:m-1},(_,p)=>J(m-p-1)-J(-p-1))), N0=-J(-m)+q;
 for(let n=Ns;n<N0+1;n++){
   const observed=new Map();
   // Every net event is represented by an index in [1-q,n]. Measure just to its right.
   for(let z=1-q;z<=n;z++){
     const p=phase(z);let inside=0;
     for(let v=1;v<=n;v++){
       const d=mod(sub(phase(v),p),D);
       if(sign(d)>0&&sign(sub(d,L))<=0)inside++;
     }
     observed.set(z,inside);
     if(inside<m){
       assert(n<N0 && z>=n-q+1 && z<=Ns || (z<=n-q)); // interiors may include coincident neutral events
       assert.equal(inside,m-1);
     }
   }
   // Sweep pure events in angle order. Every interval just after a pure exit
   // through the next pure event, but not including the latter, is testable.
   const active=[...Array.from({length:q},(_,i)=>1-q+i),...Array.from({length:q},(_,i)=>n-q+1+i)].sort((u,v)=>sign(sub(phase(u),phase(v))));
   for(let i=0;i<active.length;i++){
     const z=active[i];
     if(observed.get(z)<m){
       assert(z>=n-q+1&&z<=Ns&&n<N0);
       assert.equal(active[(i+1)%active.length],z-Ns);
     }
   }
 }
 function collision(n){
   const coords=Array.from({length:n},(_,j)=>[j+1,phase(j+1)]),
     order=coords.sort((a,b)=>sign(sub(a[1],b[1]))).map(([i])=>i);
   const dropped=new Uint8Array(n+1), rk=new Uint8Array(n+1), seen=new Map();
   function recurse(at,left){
     if(left>0){for(let j=at;j<=n-left+1;j++){dropped[j]=1;const ok=recurse(j+1,left-1);dropped[j]=0;if(ok)return true;}return false;}
     let low=0,j=0,key0="";
     for(let i=1;i<=n;i++)if(!dropped[i]){if(!low)low=i;key0+=String.fromCharCode(i-low);rk[i]=++j;}
     const out=order.filter(i=>!dropped[i]).map(i=>rk[i]), s=out.indexOf(1);
     const key=String.fromCharCode(...out.slice(s),...out.slice(0,s));
     const old=seen.get(key);
     if(old===undefined)seen.set(key,key0);
     else if(old!==key0)return true;
     return false;
   }
   return recurse(1,k);
 }
 if(exhaust){assert(collision(Ns-1));assert(!collision(Ns));}
 console.log(JSON.stringify({q,Q,k,tail,Ns,N0,exhaust}));
}
for(const args of [
 [2,3,[],2,true],[2,4,[2],3,true],[2,4,[],3,true],
 [2,4,[3],3,true],[3,4,[],3,true],[2,6,[3],4,false],
 [3,7,[2],5,false],[4,9,[3],6,false]
])fixture(...args);
