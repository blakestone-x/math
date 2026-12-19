const ab=x=>x<0n?-x:x, min=(a,b)=>a<b?a:b,max=(a,b)=>a>b?a:b;
function eg(a,b){let x=1n,y=0n,X=0n,Y=1n;while(b){let q=a/b;[a,b]=[b,a-q*b];[x,X]=[X,x-q*X];[y,Y]=[Y,y-q*Y]}return a>=0n?[a,x,y]:[-a,-x,-y];}
const gcd=(a,b)=>eg(a,b)[0], mod=(a,b)=>(a%b+b)%b;
const det=(u,v)=>u[0]*v[1]-u[1]*v[0];
const plus=(u,v,k=1n)=>[u[0]+k*v[0],u[1]+k*v[1]];
const neg=u=>[-u[0],-u[1]], sub=(u,v)=>plus(u,v,-1n);
const floor=(n,d)=>(n-mod(n,d))/d;
const ceil=(n,d)=>-floor(-n,d);
const req=(x)=>{if(!x)throw Error("assert")};
function blocks(U,V,jump=true){
 let D=det(U,V);req(D>0n);
 const [g,a,b]=eg(U[0],U[1]);req(g===1n);
 let W=[-b,a], E=det(W,V);W=plus(W,U,ceil(-E,D));E=det(W,V);
 let S=[[U,[0n,0n],1n]];
 let P=U;
 while(E>0n){
  req(E<D);
  const k=ceil(D,E);
  if(k===2n&&jump){
   const z=D-E,l=E/z,V0=sub(W,P);
   req(l>=1n);
   S.push([W,V0,l]);
   P=plus(W,V0,l-1n);W=plus(W,V0,l);
   D=E-(l-1n)*z;E-=l*z;
  }else{
   S.push([W,[0n,0n],1n]);
   const next=plus(neg(P),W,k);
   P=W;W=next;[D,E]=[E,k*E-D];
  }
 }
 req(W[0]===V[0]&&W[1]===V[1]);
 return S;
}
const same=(u,v)=>u[0]===v[0]&&u[1]===v[1];
function member(P,Q,V,L){
 if(L===1n)return same(P,Q);
 let z=sub(P,Q);if(det(V,z)!==0n)return false;
 let i=V[0]!==0n?0:1;
 return z[i]%V[i]===0n&&z[i]/V[i]>=0n&&z[i]/V[i]<L;
}
function intersection([P,U,M],[Q,V,N]){
 if(M===1n)return member(P,Q,V,N)?1n:0n;
 if(N===1n)return member(Q,P,U,M)?1n:0n;
 const Z=sub(Q,P),d=det(U,V);
 if(d!==0n){
  const a=det(Z,V),b=det(Z,U);
  if(a%d!==0n||b%d!==0n)return 0n;
  const i=a/d,j=b/d;
  return i>=0n&&i<M&&j>=0n&&j<N?1n:0n;
 }
 if(det(U,Z)!==0n)return 0n;
 req(same(U,V)||same(U,neg(V))); // Adjacent rays have determinant 1, so steps are primitive.
 const t=U[0]!==0n?0:1;req(Z[t]%U[t]===0n);
 const h=Z[t]/U[t],k=h+(same(U,V)?N-1n:1n-N);
 return max(0n,min(M-1n,max(h,k))-max(0n,min(h,k))+1n);
}
function rays(p,q,b){
 const j=gcd(q,b),m=b/j,h=mod(-p*eg(q/j,m)[1],m),c=(p*j+q*h)/b;
 return [[m-q/j,-j-h+c],[q/j,-c],[0n,j],[-m,h]].map(w=>{
  const k=gcd(...w);return w.map(v=>v/k);
 });
}

const half=u=>u[1]>0n||(u[1]===0n&&u[0]>0n)?0:1;
function angular(u,v){if(half(u)!==half(v))return half(u)-half(v);const a=det(u,v);return a>0n?-1:a<0n?1:0;}
const end=([P,U,M])=>plus(P,U,M-1n);
function ordered(S){
 const T=[];
 for(const B of S){
  const [P,U,M]=B;
  if(angular(P,end(B))<=0){T.push(B);continue}
  req(M>1n&&half(P)===1&&half(end(B))===0);
  let l=0n,h=M-1n;
  while(h-l>1n){const z=(h+l)/2n;if(half(plus(P,U,z))===0)h=z;else l=z;}
  T.push([P,U,h],[plus(P,U,h),U,M-h]);
 }
 let s=0;for(let k=1;k<T.length;k++)if(angular(T[k][0],T[s][0])<0)s=k;
 const out=T.slice(s).concat(T.slice(0,s));
 for(let i=1;i<out.length;i++)req(angular(end(out[i-1]),out[i][0])<0);
 return out;
}
function mergeCount(S){
 let A=ordered(S),B=ordered(S.map(([P,U,M])=>[neg(P),neg(U),M])),i=0,j=0,v=0n;
 while(i<A.length&&j<B.length){
  const X=A[i],Y=B[j],a=end(X),b=end(Y);
  if(angular(a,Y[0])<0){i++;continue}
  if(angular(b,X[0])<0){j++;continue}
  v+=intersection(X,Y);const k=angular(a,b);if(k<=0)i++;if(k>=0)j++;
 }
 return v;
}

function compressed(p,q,b,crosscheck=false){
 const r=rays(p,q,b),S=r.flatMap((v,i)=>blocks(v,r[(i+1)%4]));
 let count=mergeCount(S),size=S.reduce((a,B)=>a+B[2],0n);
 if(crosscheck){let slow=0n;for(const B of S)for(const [Q,V,N] of S)slow+=intersection(B,[neg(Q),neg(V),N]);req(slow===count);}
 req(count%2n===0n);
 return {G:max(2n,count/2n),count,size,blocks:S.length};
}
function ordinary(p,q,b){
 const r=rays(p,q,b),S=r.flatMap((v,i)=>blocks(v,r[(i+1)%4],false));
 const T=new Set(S.map(([v])=>v.join(",")));
 req(T.size===S.length);let n=0n;
 for(const [v] of S)if(T.has(neg(v).join(",")))n++;
 return {count:n,size:BigInt(S.length)};
}
function literal(p,q,b){
 const w=[0,p,q,b],out=[];
 let b2=new Uint8Array(0),b1=new Uint8Array([1]);
 for(let h=1;h<=2*b;h++){
  const c=new Uint8Array(h*b+1);
  for(let t=0;t<c.length;t++){
   const adj=w.map((a,i)=>b1[t-a]?1<<i:0);let mask=adj.reduce((a,v)=>a|v,0);
   if(!mask)continue;c[t]=1;
   for(let i=0;i<4;i++)for(let j=i+1;j<4;j++)if(b2[t-w[i]-w[j]]){adj[i]|=1<<j;adj[j]|=1<<i}
   let comp=0;while(mask){comp++;let z=mask&-mask,prev=0;while(z!==prev){prev=z;for(let i=0;i<4;i++)if((prev>>i)&1)z|=adj[i]}mask&=~prev}
   if(comp>1)out.push(comp-1);
  }
  [b2,b1]=[b1,c];
 }
 return BigInt(out.reduce((a,b)=>a+b,0));
}
let cases=0,dp=0,ci=new Set(),maxgain=0;
for(let b=3;b<=45;b++)for(let p=1;p<b;p++)for(let q=p+1;q<b;q++)if(gcd(gcd(BigInt(p),BigInt(q)),BigInt(b))===1n){
 const x=[p,q,b].map(BigInt),C=compressed(...x,true),S=ordinary(...x);
 req(C.count===S.count&&C.size===S.size);cases++;
 if(b<=24){const L=literal(p,q,b);if(C.G!==L)throw Error([p,q,b,C.G,L].join(","));dp++;if(L===2n)ci.add(String(C.count/2n));}
 maxgain=Math.max(maxgain,Number(C.size)/C.blocks);
}
const large=10n**100n+37n,C=compressed(1n,large-1n,large);
console.log({cases,dp,ci:[...ci],maxgain,huge:{G:String(C.G),size:String(C.size),blocks:C.blocks}});
