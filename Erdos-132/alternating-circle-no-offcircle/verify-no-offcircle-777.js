"use strict";
const add=(a,b,sg=1n)=>{const c={...a};for(const [i,v] of Object.entries(b))c[i]=(c[i]??0n)+sg*v;return c;};
const mul=(a,b)=>{const c={};for(const [i,u] of Object.entries(a))for(const [j,v] of Object.entries(b)){const k=+i+ +j;c[k]=(c[k]??0n)+u*v;}return c;};
const sub=(a,b)=>add(a,b,-1n);
const L=r=>({0:2n,[r]:-1n,[-r]:-1n});
const gcd=(a,b)=>b===0n?(a<0n?-a:a):gcd(b,a%b);
function conv(a) {
 let yy={0:a[0]??0n}, c0={0:2n},c1={1:1n};
 for(let k=1;k<=17;k++){if((a[k]??0n)!==(a[-k]??0n))throw Error("not symmetric");for(const [i,u] of Object.entries(c1))yy[i]=(yy[i]??0n)+u*(a[k]??0n);[c0,c1]=[c1,sub(mul(c1,{1:1n}),c0)];}
 const p=Array.from({length:18},(_,i)=>yy[i]??0n);
 while(p.length&&p.at(-1)===0n)p.pop();
 return p;
}
function divide(p,k){
 let a=[...p];
 for(let i=p.length-1;i>=1;i--)a[i-1]+=k*a[i];
 if(a[0]!==0n)return null;
 return a.slice(1);
}
function clean(p){
 for(const k of [2n,-2n])for(;;){if(p.length<2)break;const q=divide(p,k);if(q===null)break;p=q;}
 let g=p.reduce(gcd,0n);if(p.at(-1)<0n)g=-g;
 return p.map(a=>(a/g).toString()).join(",");
}
const pending=[];
let zero=0,degree=0,constant=0,examined=0,qualified=[], uniq=new Set();
for(const t of [0,4])for(let i=t;i<t+4;i++)for(let j=i+1;j<t+4;j++)for(let k=j+1;k<t+4;k++){
 const A=h=>({[h-i]:1n}),B=h=>({[i-h]:1n});
 const a1=sub(A(j),A(i)),a2=sub(A(k),A(i)),b1=sub(B(j),B(i)),b2=sub(B(k),B(i)),d=sub(mul(b1,a2),mul(b2,a1)),ds=mul(d,d);
 for(let I=1;I<=7;I++)for(let J=1;J<=7;J++)for(let K=1;K<=7;K++){
  if(I===J&&J===K)continue; // This assignment would put the point at the circle center.
  examined++;const u=sub(mul(sub(L(I),L(J)),a2),mul(sub(L(I),L(K)),a1));
  const v=sub(mul(sub(L(I),L(K)),b1),mul(sub(L(I),L(J)),b2));
  const E=(h,R)=>conv(sub(mul(sub(u,mul(A(h),d)),sub(v,mul(B(h),d))),mul(L(R),ds)));
  const p=E(i,I);if(!p.length){zero++;if(!Object.values(sub(mul(u,v),ds)).every(x=>x===0n))throw Error("identity not on circle");qualified.push([i,j,k,I,J,K]);continue;}
  const str=clean(p);
  if(!str.includes(",")){constant++;continue;}uniq.add(str);pending.push({i,j,k,I,J,K,E,str,C:conv(sub(mul(u,v),ds))});degree=Math.max(degree,str.split(",").length-1);
 }
}

const strip=p=>{while(p.length&&p.at(-1)===0n)p.pop();return p;};
const primitive=p=>{const g=p.reduce(gcd,0n);return g>0n?p.map(x=>x/g):p;};
function rem(a,b){
 let p=[...a],l=b.at(-1),aL=l<0n?-l:l,sign=l<0n?-1n:1n;
 while(p.length>=b.length){
  const k=p.length-b.length,val=p.at(-1)*sign;p=p.map(x=>x*aL);
  for(let i=0;i<b.length;i++)p[i+k]-=val*b[i];p=primitive(strip(p));
 }
 return p;
}
function sg(p,n,d){
 let ans=0n,dp=1n;
 for(let i=p.length-1;i>=0;i--){ans=ans*n+p[i]*dp;dp*=d;}
 return ans<0n?-1:ans>0n?1:0;
}
function variations(a,n,d){let res=0,prev=0;for(const p of a){const s=sg(p,n,d);if(s){res+=+(prev!==0&&prev!==s);prev=s;}}return res;}
function sturm(p){
 const a=[p,p.slice(1).map((v,i)=>v*BigInt(i+1))];
 for(;;){const r=rem(a.at(-2),a.at(-1));if(!r.length)break;a.push(r.map(x=>-x));}
 return a;
}
let relevant=0,rootBound=0;const rel=[];
for(const str of uniq){
 const p=str.split(",").map(BigInt),a=sturm(p),N=variations(a,-2n,1n)-variations(a,-9n,5n);
 if(sg(p,-2n,1n)===0||sg(p,-9n,5n)===0)throw Error("bad boundary");
 if(N){relevant++;rootBound+=N;rel.push([str,N]);}
}
console.log(JSON.stringify({examined,zero,constant,degree,distinctPhasePolynomials:uniq.size,relevant,rootBound}));

const sig=p=>p.map(String).join(",");
const gpoly=(a,b)=>{while(b.length){[a,b]=[b,rem(a,b)];}a=primitive(a);return a.at(-1)<0n?a.map(x=>-x):a;};
const has=(p)=>{if(p.length<2)return false;const a=sturm(p);return variations(a,-2n,1n)>variations(a,-9n,5n);};
const scope=new Set(rel.map(x=>x[0]));
let tried=0,need=0,valid=0;const polys=new Set();
for(const c of pending){
 if(!scope.has(c.str))continue;tried++;
 let F=c.str.split(",").map(BigInt);
 const divideExact=(a,b)=>{let p=[...a],l=b.at(-1),ans=Array(a.length-b.length+1).fill(0n);
  for(let j=p.length-b.length;j>=0;j--){const v=p[j+b.length-1];if(v%l!==0n)throw Error("fractional quotient");ans[j]=v/l;for(let i=0;i<b.length;i++)p[i+j]-=ans[j]*b[i];}
  if(p.some(x=>x!==0n))throw Error("not exact");return primitive(ans);
 };
 for(;;){const g=gpoly(F,c.C);if(g.length<2)break;F=divideExact(F,g);}
 if(!has(F))continue;
 const good=[];
 for(let h=0;h<8;h++){
  if(h===c.i||h===c.j||h===c.k)continue;
  const gs=new Map();
  for(let r=1;r<=7;r++){
   const E=c.E(h,r),g=gpoly(F,E);
   if(g.length>1&&has(g))gs.set(sig(g),g);
  }
  if(gs.size)good.push([...gs.values()]);
 }
 if(good.length<3)continue;need++;
 let got=false;
 for(let i=0;i<good.length;i++)for(let j=i+1;j<good.length;j++)for(let k=j+1;k<good.length;k++){
  for(const X of good[i])for(const Y of good[j]){
   const p=gpoly(X,Y);if(p.length<2)continue;
   for(const Z of good[k]){const q=gpoly(p,Z);if(q.length>1&&has(q)){polys.add(sig(q));got=true;}}
  }
 }
 if(got)valid++;
}
console.log(JSON.stringify({tried,need,valid,polys:[...polys]}));

if(valid!==0)throw Error('noncentral off-circle recipe remains');
