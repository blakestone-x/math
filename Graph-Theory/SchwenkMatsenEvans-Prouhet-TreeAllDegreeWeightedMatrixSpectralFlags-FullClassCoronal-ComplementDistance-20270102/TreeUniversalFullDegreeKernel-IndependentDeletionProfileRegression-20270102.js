// Independent direct deletion-profile DP over exact prime-field evaluations.
// This checks the full extended signature, not the generating-algebra proof.
const shape=["((x((xx)(xx)))((x(x(xx)))(x(x((x(xx))(x(xx)))))))","(((x(xx))(x(xx)))(x((x(x(xx)))(x(x((xx)(xx)))))))"];
function parse(s){let i=0;function rec(){if(s[i++]==="x")return [];let u=rec(),v=rec();if(s[i++]!==")")throw Error("parse");return [u,v]}return rec()}
const L=shape.map(parse);
function binom(n,k){let a=1;for(let i=1;i<=k;i++)a=a*(n+1-i)/i;return a}
function type(base,M,s){return Array.from({length:M},(_,i)=>base[+(i<s)])}
function parity(base,M,p){let out=[];for(let s=p;s<=M;s+=2){let t=type(base,M,s);for(let j=0;j<binom(M,s);j++)out.push(t)}return out}
const U=[parity(L,3,0),parity(L,3,1)];
const P=10000019; // verified prime by trial division
for(let p=2;p*p<=P;p++)if(P%p===0)throw Error("not prime")
const mul=(a,b)=>a*b%P,add=(a,b)=>(a+b)%P,sub=(a,b)=>(a-b+P)%P;
function check(seed,K){
const x=d=>(seed*(d+1)**3+317*d+137)%P,
 u=d=>(7919*seed+37*(d+2)**2+71*d)%P,
 w=(a,b)=>(seed*(a+1)*(b+1)+13*(a*a+b*b)+43*(a+b)+419)%P;
const invCache=new Map;
function inv(a){if(!a)throw Error("singular seed");if(invCache.has(a))return invCache.get(a);let e=P-2,b=a,r=1;while(e){if(e%2)r=mul(r,b);b=mul(b,b);e=Math.floor(e/2)}invCache.set(a,r);return r}
// tuple eta,d,F0,F1,B,R0,R1,C0,C1
function profile(C,deleted){
 if(deleted){let f=1,c=0;for(let v of C){f=mul(f,v[2]);c=add(c,v[7])}return[0,0,f,f,0,0,0,c,c]}
 let d=0,B=1,cc=0;for(let v of C){d+=v[0];B=mul(B,v[3]);cc=add(cc,v[8])}
 let ans=[1,d,0,0,B,0,0,0,0];
 for(let p=0;p<2;p++){let S=x(d+p),N=u(d+p);for(let v of C)if(v[0]){
 let a=w(d+p,v[1]+1);S=sub(S,mul(mul(a,a),mul(v[4],inv(v[3]))));N=sub(N,mul(a,v[6]));}
 let q=inv(S);ans[2+p]=mul(B,S);ans[5+p]=mul(N,q);ans[7+p]=add(cc,mul(mul(N,N),q));}
 return ans
}
const memo=new Map;
function dp(T){const key=JSON.stringify(T);if(memo.has(key))return memo.get(key);
let D=T.map(dp),base=D.map(a=>a[0].values().next().value[0]),out=Array.from({length:K+1},()=>new Map);
function ins(j,p,c){let k=p.join(","),v=out[j].get(k);if(v)v[1]+=c;else out[j].set(k,[p,c])}
for(let j=0;j<=K;j++)for(let root=0;root<=1&&root<=j;root++){
let r=j-root;
if(r===0)ins(j,profile(base,root),1);
if(r===1||r===2)for(let i=0;i<D.length;i++)for(let [v,c] of D[i][r].values()){
let a=base.slice();a[i]=v;ins(j,profile(a,root),c)}
if(r===2)for(let i=0;i<D.length;i++)for(let h=i+1;h<D.length;h++)for(let [v,c] of D[i][1].values())for(let [z,d] of D[h][1].values()){
let a=base.slice();a[i]=v;a[h]=z;ins(j,profile(a,root),c*d)}
}
memo.set(key,out);return out
}
function same(a,b,k){for(let j=0;j<=k;j++){if(a[j].size!==b[j].size)throw Error("size");for(let [p,v] of a[j])if(b[j].get(p)?.[1]!==v[1])throw Error("count")}}
const [a,b]=L.map(dp).map(x=>x[0].values().next().value[0]);for(let i=0;i<=4;i++)if(a[i]!==b[i])throw Error("base weighted");
same(dp(U[0]),dp(U[1]),0);
for(let k=0;k<=K;k++){const A=dp(parity(U,k+1,0)),B=dp(parity(U,k+1,1));same(A,B,k);console.log("PASS seed",seed,"k",k,"distinct profiles",A.slice(0,k+1).map(m=>m.size))}
}
check(1237,2);check(6989,2);
