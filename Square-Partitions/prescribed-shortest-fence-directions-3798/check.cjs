// Exact Q(i) Laurent moment check for x=atan(sqrt(5)); no dependencies.
const assert=require("node:assert/strict");
const z=()=>[0n,0n], add=([a,b],[c,d])=>[a+c,b+d];
const mul=([a,b],[c,d])=>[a*c-b*d,a*d+b*c];
const neg=([a,b])=>[-a,-b],abs=a=>a<0n?-a:a;
function get(a,k){return a.get(k)??z();}
function conv(a,b) {
  const c=new Map();
  for(const [i,x] of a)for(const [j,y] of b)c.set(i+j,add(get(c,i+j),mul(x,y)));
  return c;
}
function moment(a,b,k) {let c=z();for(const [i,x] of a)c=add(c,mul(x,get(b,k-i)));return c;}
function dp(m) {
  if(m.length===0)return 1n;
  return m[0].reduce((s,x,j)=>s+(j%2?-1n:1n)*x*dp(m.slice(1).map(r=>r.filter((_,i)=>i!==j))),0n);
}
// The real factor (1-cos(beta-beta_i)) scaled by 2 times its point denominator.
function factor(re,im,den){return new Map([[-1,[-re,-im]],[0,[2n*den,0n]],[1,[-re,im]]]);}
function cosine(n){return new Map([[-n,[1n,0n]],[n,[1n,0n]]]);}
function sine(n){return new Map([[-n,[0n,1n]],[n,[0n,-1n]]]);}
const p=[factor(1n,0n,1n),factor(0n,1n,1n),factor(-3n,-4n,5n)].reduce(conv);
const N=128, scale=8n*40n, pow=scale**BigInt(N);
const Q=new Map([...p].map(([k,x])=>[k,neg(x)]));Q.set(0,add(get(Q,0),[scale,0n]));
let power=new Map([[0,[1n,0n]]]);
for(let j=0;j<N;j++)power=conv(power,Q);
const W=new Map([...power].map(([k,x])=>[k,neg(x)]));W.set(0,add(get(W,0),[pow,0n]));
const phi=[cosine(1),sine(1),cosine(4),sine(4)];
const real=([a,b])=>{assert.equal(b,0n);return a;};
// W / pow is the saturation. Squared weight preserves its leading nodal coefficients.
const G=phi.map(a=>phi.map(b=>real([...conv(a,b)].reduce((s,[k,x])=>add(s,mul(x,moment(W,W,-k))),z()))));
const rhs=phi.map(a=>-pow*real(moment(a,W,0)));
const determinant=dp(G);
assert(determinant>0n);
const nums=rhs.map((_,j)=>dp(G.map((row,i)=>row.map((v,k)=>k===j?rhs[i]:v))));
for(let i=0;i<4;i++)assert.equal(G[i].reduce((t,v,j)=>t+v*nums[j],0n),rhs[i]*determinant);
const bound=2n*nums.reduce((s,n)=>s+abs(n),0n);
assert(bound<determinant);
// Check integer tangent polynomial for n=4 and t^2=5: (4t-4t^3)/(1-6t^2+t^4)=4t.
assert.equal(4n-4n*5n,4n*(1n-6n*5n+25n));
console.log({N,exactMomentEquations:4,positiveMultiplier:bound<determinant,boundThousandths:Number((1000n*bound+determinant-1n)/determinant)});

