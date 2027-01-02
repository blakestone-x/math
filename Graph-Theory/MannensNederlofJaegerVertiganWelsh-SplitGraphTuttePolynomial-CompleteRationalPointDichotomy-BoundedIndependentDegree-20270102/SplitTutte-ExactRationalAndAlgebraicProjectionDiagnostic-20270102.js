// Exact rationals; compressed split-ear partition evaluation and independent edge-subset checks.
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a}
class Q{constructor(a,b=1n){a=BigInt(a);b=BigInt(b);if(!b)throw Error("zero denom");if(b<0n){a=-a;b=-b}let g=gcd(a,b);this.a=a/g;this.b=b/g}add(x){x=q(x);return new Q(this.a*x.b+x.a*this.b,this.b*x.b)}sub(x){x=q(x);return new Q(this.a*x.b-x.a*this.b,this.b*x.b)}mul(x){x=q(x);return new Q(this.a*x.a,this.b*x.b)}div(x){x=q(x);return new Q(this.a*x.b,this.b*x.a)}pow(n){if(n<0)return new Q(this.b,this.a).pow(-n);return new Q(this.a**BigInt(n),this.b**BigInt(n))}eq(x){x=q(x);return this.a===x.a&&this.b===x.b}toString(){return this.a+'/'+this.b}}
const q=x=>x instanceof Q?x:new Q(x),Z=q(0),O=q(1);
function* parts(n){if(!n){yield [];return}let a=[0];function* g(i,m){if(i===n){yield a.slice();return}for(let v=0;v<=m+1;v++){a[i]=v;yield* g(i+1,Math.max(m,v))}}yield* g(1,0)}
function pairs(n){let e=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)e.push([i,j]);return e}
function fall(x,k){let z=O;for(let i=0;i<k;i++)z=z.mul(x.sub(i));return z}
function ck(x,k){if(!x.eq(0))return fall(x,k);let z=O;for(let i=1;i<k;i++)z=z.mul(-i);return z}
function W(x,y,P,S){let m=new Map;for(let v of S)m.set(P[v],(m.get(P[v])||0)+1);let z=x;for(let a of m.values())z=z.add(y.pow(a).sub(1));return z}
function model(x,y,n,ears,pin=()=>true){let z=Z;for(let P of parts(n)){if(!pin(P))continue;let M=pairs(n).filter(([u,v])=>P[u]===P[v]).length,k=Math.max(...P)+1;let f=ck(x,k).mul(y.pow(M));for(let [S,r]of ears)f=f.mul(W(x,y,P,S).pow(r));z=z.add(f)}return z}
function rc(x,v,n,E){let z=Z;for(let h=0;h<2**E.length;h++){let P=Array.from({length:n},(_,i)=>i),k=n,s=0;function f(i){while(P[i]!==i)i=P[i];return i}for(let i=0;i<E.length;i++)if(h>>i&1){s++;let[u,w]=E[i].map(f);if(u!==w){P[u]=w;k--}}let z0=x.eq(0)?q(k===1?1:0):x.pow(k);z=z.add(z0.mul(v.pow(s)))}return z}
function lerp(xs,ys,z){z=q(z);let s=Z;for(let i=0;i<xs.length;i++){let a=ys[i];for(let j=0;j<xs.length;j++)if(i!==j)a=a.mul(z.sub(xs[j]).div(xs[i].sub(xs[j])));s=s.add(a)}return s}
let checks=0;
for(let xx of [q(0),q(1),q(-1),new Q(1,2)])for(let y of [q(-3),q(-2),q(2),new Q(1,2)]){let x=xx.sub(1).mul(y.sub(1));for(let n=2;n<=3;n++){let E=pairs(n),ear=[];for(let S of [...E,...(n===3?[[0,1,2]]:[])]){let i=n+ear.length;ear.push([S,1]);for(let v of S)E.push([i,v]);if(!model(x,y,n,ear).eq(rc(x,y.sub(1),i+1,E)))throw Error("partition oracle");checks++}}}
// Verify all rational branches with direct exact projected core products on n=3.
const n=3,H=[[0,1],[1,2]],M=3,m=2;
function run(x,y,kind,h=0){x=q(x);y=q(y);let z=x.sub(1).mul(y.sub(1)),shift=0,Y=y,factor=O,core=n,pin=()=>true,ear=(u,v)=>[u,v];
 if(kind==="distinct"){core=n+h;shift=h;pin=P=>new Set(P.slice(n)).size===h&&P.slice(0,n).every(a=>!P.slice(n).includes(a));let aa=Array.from({length:h},(_,i)=>n+i);ear=(u,v)=>[...aa,u,v];factor=z.eq(0)?ck(z,h):fall(z,h)}
 if(kind==="clones"){core=2*n;Y=y.pow(4);pin=P=>P.slice(0,n).every((a,i)=>a===P[n+i]);ear=(u,v)=>[u,n+u,v];factor=y.pow(n)}
 if(kind==="triple"){core=n+3;shift=3;pin=P=>new Set(P.slice(n)).size===3&&P.slice(0,n).every(a=>!P.slice(n).includes(a));ear=(u,v)=>x.eq(-2)?[n,n+1,n+2,u,v]:[n,u,v];factor=z.eq(0)?ck(z,3):fall(z,3)}
 if(kind==="collision"){core=n+3;shift=2;pin=P=>new Set(P.slice(n)).size===2&&P.slice(0,n).every(a=>!P.slice(n).includes(a));ear=(u,v)=>[n,u,v];factor=fall(z,2).mul(y).mul(3)}
 // find a surviving equal & a surviving unequal partition to get actual local factors.
 let A,B;
 for(let P of parts(core))if(pin(P)){if(P[0]===P[1])A=W(z,y,P,ear(0,1));else B=W(z,y,P,ear(0,1));if(A&&B)break}
 let r=A.div(B),xs=Array.from({length:M+1},(_,i)=>r.pow(i)),ys=Array.from({length:m+1},(_,i)=>r.pow(i)),v=[];
 for(let p=0;p<=M;p++){let a=[];for(let s=0;s<=m;s++){let es=[...pairs(n).map(([u,v])=>[ear(u,v),p]),...H.map(([u,v])=>[ear(u,v),s])];a.push(model(z,y,core,es,pin).div(factor).div(B.pow(p*M+s*m)))}v.push(lerp(ys,a,2))}
 let ans=lerp(xs,v,O.div(Y)),target=rc(z.sub(shift),O,n,H);if(!ans.eq(target))throw Error("branch "+[x,y,kind,String(ans),String(target)]);checks++}
run(0,2,"generic");run(1,2,"generic");run(1,-1,"distinct",1);run(-2,2,"distinct",2);run(-3,3,"distinct",3);run(-1,2,"clones");run(1,-3,"triple");run(-2,3,"triple");run(new Q(1,2),-2,"collision");
// q=2 asymmetric spin interpolation: n=3, h=2, y=2, exact literal spin enumeration.
let y=q(2),h=2,t=y.pow(h),A1=O.add(y.mul(t)),B1=t.add(y),A=O.add(y.pow(2).mul(t)),B=y.mul(t.add(1)),C0=t.add(y.pow(2)),sig=A1.div(B1),rho=A.mul(C0).div(B.pow(2)),dc=[1,2,1],ret=[];
for(let p=0;p<=m;p++){
 let vals=Array.from({length:n+1},()=>Array(2*m+1).fill(Z));
 for(let S=0;S<1<<n;S++){let j=0,d=0,e=0;for(let u=0;u<n;u++)if(S>>u&1){j++;d+=dc[u]}for(let [u,v]of H)if((S>>u&1)&&(S>>v&1))e++;let Mj=(h+j)*(h+j-1)/2+(n-j)*(n-j-1)/2,raw=y.pow(Mj);for(let [u,v]of H)raw=raw.mul((S>>u&1)?((S>>v&1)?A:B):((S>>v&1)?B:C0)).pow(1); // p tested independently below
 let norm=y.pow(Mj).mul(B.div(C0).pow(p*d)).mul(rho.pow(p*e)),direct=y.pow(Mj);for(let [u,v]of H)direct=direct.mul(((S>>u&1)?((S>>v&1)?A:B):((S>>v&1)?B:C0)).pow(p));direct=direct.div(C0.pow(p*m));if(!norm.eq(direct))throw Error("two-spin factor");vals[j][d]=vals[j][d].add(norm);checks++}
 let vv=Z;for(let j=0;j<=n;j++)for(let d=0;d<=2*m;d++){let Mj=(h+j)*(h+j-1)/2+(n-j)*(n-j-1)/2;vv=vv.add(vals[j][d].div(y.pow(Mj)).div(B.div(C0).pow(p*d)))}ret.push(vv)
}
if(!lerp(ret.map((_,i)=>rho.pow(i)),ret,0).eq(5))throw Error("independent count");
console.log({checks,allExact:true,q2IndependentSets:5});

// Weighted forest checks on actual small simple split graphs, including singular clone cancellation.
function forests(w,n,E){let out=0n,M=E.length;let pow=Array.from({length:M+1},(_,i)=>w.a**BigInt(i)*w.b**BigInt(M-i));for(let h=0;h<2**M;h++){let P=Array.from({length:n},(_,i)=>i),s=0,ok=true;function f(i){while(P[i]!==i)i=P[i];return i}for(let i=0;i<M;i++)if(h>>i&1){s++;let[u,v]=E[i].map(f);if(u===v){ok=false;break}P[u]=v}if(ok)out+=pow[s]}return new Q(out,w.b**BigInt(M))}
let forestChecks=0;for(let k=0;k<=3;k++){let n=2,E=[[0,1]];for(let i=0;i<k;i++)E.push([0,n],[1,n++]);let w=O,B=O.add(w.mul(2)),z=forests(w,n,E),R=B.pow(k).mul(O.add(w.add(w.pow(2).mul(k).div(B))));if(!z.eq(R))throw Error("forest ordinary");forestChecks++}
for(let k=0;k<=2;k++){let n=4,E=pairs(4);for(let i=0;i<2;i++)E.push([2*i,n],[2*i+1,n++]);for(let i=0;i<k;i++)E.push([0,n],[1,n],[2,n++]);let w=new Q(-1,2),B=O.add(w.mul(3)),R=w.pow(4).mul(B.pow(k)).mul(O.add(w.mul(4).add(w.pow(2).mul(2*k).div(B))));if(!forests(w,n,E).eq(R))throw Error("forest singular");forestChecks++}
console.log({forestChecks,exact:true});

// Exact quadratic-field check for the algebraic two-spin transfer, y=sqrt(2).
class R2{constructor(a,b=0){this.a=q(a);this.b=q(b)}add(x){x=r2(x);return new R2(this.a.add(x.a),this.b.add(x.b))}sub(x){x=r2(x);return new R2(this.a.sub(x.a),this.b.sub(x.b))}mul(x){x=r2(x);return new R2(this.a.mul(x.a).add(this.b.mul(x.b).mul(2)),this.a.mul(x.b).add(this.b.mul(x.a)))}div(x){x=r2(x);let n=x.a.pow(2).sub(x.b.pow(2).mul(2));return this.mul(new R2(x.a.div(n),Z.sub(x.b).div(n)))}pow(k){let a=r2(1);for(let i=0;i<k;i++)a=a.mul(this);return a}eq(x){x=r2(x);return this.a.eq(x.a)&&this.b.eq(x.b)}}
function r2(x){return x instanceof R2?x:new R2(x)}
function lerp2(xs,ys,z){z=r2(z);let s=r2(0);for(let i=0;i<xs.length;i++){let a=ys[i];for(let j=0;j<xs.length;j++)if(i!==j)a=a.mul(z.sub(xs[j]).div(xs[i].sub(xs[j])));s=s.add(a)}return s}
let Y=new R2(0,1),T=Y.pow(2),U1=T.mul(Y).add(1),V1=T.add(Y),A2=T.mul(Y.pow(2)).add(1),B2=Y.mul(T.add(1)),C2=T.add(Y.pow(2)),sg=U1.div(V1),rr=A2.mul(C2).div(B2.pow(2));if(!rr.eq(new Q(10,9)))throw Error("quadratic ratio");
let result=[];for(let p=0;p<=m;p++){let grid=[];for(let alpha=0;alpha<=n;alpha++){let row=[];for(let beta=0;beta<=2*m;beta++){let z=r2(0);for(let S=0;S<1<<n;S++){let j=0,d=0;for(let u=0;u<n;u++)if(S>>u&1){j++;d+=dc[u]}let Mj=(h+j)*(h+j-1)/2+(n-j)*(n-j-1)/2,w=Y.pow(Mj);for(let [u,v]of H)w=w.mul(((S>>u&1)?((S>>v&1)?A2:B2):((S>>v&1)?B2:C2)).pow(p));for(let u=0;u<n;u++)w=w.mul(((S>>u&1)?U1:V1).pow(alpha+beta*dc[u]));z=z.add(w)}row.push(z.div(C2.pow(p*m)).div(V1.pow(alpha*n+2*beta*m)))}grid.push(row)}
 // coefficient extraction via inverse Vandermonde Lagrange coefficients.
 function coefficients(xs,ys){let out=Array(xs.length).fill(r2(0));for(let i=0;i<xs.length;i++){let P=[r2(1)],d=r2(1);for(let j=0;j<xs.length;j++)if(i!==j){let V=Array(P.length+1).fill(r2(0));for(let k=0;k<P.length;k++){V[k]=V[k].sub(P[k].mul(xs[j]));V[k+1]=V[k+1].add(P[k])}P=V;d=d.mul(xs[i].sub(xs[j]))}for(let k=0;k<P.length;k++)out[k]=out[k].add(P[k].mul(ys[i]).div(d))}return out}
 let xx=grid.map((_,i)=>sg.pow(i)),yy=grid[0].map((_,i)=>sg.pow(i)),V=grid.map(row=>coefficients(yy,row)),z=r2(0);for(let d=0;d<=2*m;d++){let col=coefficients(xx,V.map(row=>row[d]));for(let j=0;j<=n;j++){let Mj=(h+j)*(h+j-1)/2+(n-j)*(n-j-1)/2;z=z.add(col[j].div(Y.pow(Mj)).div(B2.div(C2).pow(p*d)))}}result.push(z)}
if(!lerp2(result.map((_,i)=>rr.pow(i)),result,0).eq(5))throw Error("quadratic independent count");
console.log({quadraticFullInterpolation:true,independentSets:5});
