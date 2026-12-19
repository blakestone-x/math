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

const pairs=[ [0,1],[0,2],[0,3],[1,2],[1,3],[2,3] ];
let seed=331; const rand=n=>((seed=(Math.imul(seed,1664525)+1013904223)>>>0)%n);
let shapes=0, tested=0, extra=0, zeroM=0, opposite=0, sameSign=0;
for(const [g,n] of [[1,1009],[2,1009],[3,2003],[5,4001],[1,5003],[1,7919],[7,10007]]){
 const b=g*n,B=BigInt(b),G=BigInt(g),bn=BigInt(n);
 for(let A=1;A<=55;A++)for(let C=1;C<=Math.min(9,A);C++){
  const a=BigInt(A),c=BigInt(C);if(gcd(a,c)!==1n||g*g*A*C>b/10)continue;
  for(const plusSign of [true,false]){
   let found=0;
   for(let hTry=0;hTry<18;hTry++){
    const h=plusSign?1+rand(g*(A+C)-1):-1-rand(Math.max(1,g*C-1));
    if(!plusSign&&h<=-g*C)continue;
    const hh=BigInt(h);if(gcd(hh,G)!==1n)continue;
    const congr=Number(mod(hh*bn*eg(a,c)[1],c));
    let count=0;
    for(let pTry=0;pTry<41;pTry++){
     const p=congr+C*rand(Math.floor(b/C));if(!p)continue;
     const q=(plusSign? h*n-A*p:A*p-h*n)/C;
     if(!(p<q&&q<b)||gcd(gcd(BigInt(p),BigInt(q)),B)!==1n)continue;
     const P=BigInt(p),Q=BigInt(q);
     const V=[(plusSign?-(g*(A+C)):-g*(A-C))+h,g*A,(plusSign?1:-1)*g*C,-h];
     const Ds=[b-q,b-p,q-p,b,q,p];
     if(!pairs.every(([i,j],k)=>V[i]*V[j]>0||Ds[k]>=4*Math.abs(V[i]*V[j])))continue;
     const L=plusSign?(q-p)/((-V[0])*h): b/(g*g*A*C);if(L<10)continue;
     // The root real length calculation below uses b(y-x)=q-p, not a floating weight.
     
     const oldGuard=Math.min(p,q-p,b-q)>=8*g*g*(A*A+C*C);
     if(oldGuard&&((p+h)%19!==0))continue;
     let w0;
     if(plusSign){const [,x,y]=eg(a,c);w0=[-y,x];}
     else {const [,x,y]=eg(c,a);w0=[x,y];}
     const slide=mod(-(P*w0[0]+Q*w0[1])*eg(hh,G)[1],G);
     const w=plus(w0.map(z=>z*bn),[a,plusSign?c:-c],slide);
     req((P*w[0]+Q*w[1])%B===0n&&det([G*a,plusSign?G*c:-G*c],w)===B);
     let implied;
     if(plusSign){const z=(P*w[0]+Q*w[1])/B;implied=ceil(z-w[0]-w[1],BigInt(-V[0]))-floor(-z,hh)+2n;sameSign++}
     else {const den=G*a,z=mod(w[0],den);implied=ceil(B-G*c*z,G*G*a*c)+2n+(z?1n:0n);opposite++}
     const exact=compressed(P,Q,B).G;
     if(exact!==implied){if(exact+1n!==implied)throw Error([g,n,A,C,plusSign,h,p,q,exact,implied].join(","));zeroM++}
     tested++;if(!oldGuard)extra++;
     if(++found>=9)break;
    }
    if(found>=9)break;
   }
   if(found)shapes++;
  }
 }
}
console.log({shapes,tested,extra,zeroM,opposite,sameSign});
