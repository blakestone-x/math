
function gcd(a,b){while(b){[a,b]=[b,a%b]}return a}
function lcm(a,b){return a/gcd(a,b)*b}
function make(name,n,mul,C){
const e=0, inv=Array.from({length:n},(_,a)=>{for(let b=0;b<n;b++)if(mul(a,b)===0&&mul(b,a)===0)return b;throw Error("inv")});
const co=(a,b)=>mul(mul(mul(a,b),inv[a]),inv[b]),cn=(a,b)=>mul(mul(inv[b],a),b);
function cl(a){return [...new Set(Array.from({length:n},(_,b)=>cn(a,b)))].sort((a,b)=>a-b)}
function ord(a){let b=a,k=1;while(b!==0){b=mul(b,a);k++;if(k>n)throw Error("ord")}return k}
function subgen(S){let A=new Set([0]),L=[0];for(let i=0;i<L.length;i++)for(const s of S){let t=mul(L[i],s);if(!A.has(t)){A.add(t);L.push(t)}}return L.sort((a,b)=>a-b)}
return {name,n,mul,C,inv,co,cn,cl,ord,subgen}
}
function dic(n){
const mod=(a,m)=>((a%m)+m)%m;
return make("Dic"+n,4*n,(a,b)=>{let x=a%(2*n),y=Math.floor(a/(2*n)),u=b%(2*n),v=Math.floor(b/(2*n));return mod(x+(y?-u:u)+(y&&v?n:0),2*n)+(2*n)*(y^v)},[0,n])
}
function heis(p){const mod=(a)=>((a%p)+p)%p;return make("H"+p,p**3,(a,b)=>{let x=a%p,y=Math.floor(a/p)%p,z=Math.floor(a/(p*p)),u=b%p,v=Math.floor(b/p)%p,w=Math.floor(b/(p*p));return mod(x+u)+p*mod(y+v)+p*p*mod(z+w+x*v)},Array.from({length:p},(_,i)=>i*p*p))}
function prod(A,B){return make(A.name+"x"+B.name,A.n*B.n,(a,b)=>A.mul(a%A.n,b%A.n)+A.n*B.mul(Math.floor(a/A.n),Math.floor(b/A.n)),A.C.flatMap(a=>B.C.map(b=>a+A.n*b)))}
function quotient(E,C){
const q=Array(E.n).fill(-1), reps=[];
for(let a=0;a<E.n;a++)if(q[a]<0){const j=reps.length;reps.push(a);for(const c of C)q[E.mul(a,c)]=j}
const Q=make(E.name+"/Q",reps.length,(a,b)=>q[E.mul(reps[a],reps[b])],[...new Set(E.C.map(c=>q[c]))]);
return {Q,q,reps}
}
function reduce(E,ys){
const H=E.subgen(ys.flatMap(y=>E.C.filter(c=>E.cl(y).includes(E.mul(c,y)))));
const {Q:F,q}=quotient(E,H); const {Q:G,q:toG,reps}=quotient(F,F.C);
return {F,G,toG,reps,ys:ys.map(y=>q[y]),map:q,H}
}
function zero(n){return Array(n).fill(0n)}
function dist(n,xs){let a=zero(n);for(const x of xs)a[x]++;return a}
function conv(F,a,b){let z=zero(F.n);for(let i=0;i<F.n;i++)if(a[i])for(let j=0;j<F.n;j++)if(b[j])z[F.mul(i,j)]+=a[i]*b[j];return z}
function pow(F,a,h){let r=dist(F.n,[0]);for(let i=0;i<h;i++)r=conv(F,r,a);return r}
function charsOfCenter(F){
const K=F.C, ex=K.map(k=>F.ord(k)).reduce(lcm,1);
let cur=[new Map([[0,0]])], generated=[0];
for(const k of K)if(!generated.includes(k)){
let l=1,powK=k;while(!generated.includes(powK)){powK=F.mul(powK,k);l++}
const old=generated.slice(), out=[];
for(const ch of cur)for(let a=0;a<ex;a++)if((a*l-ch.get(powK))%ex===0){let m=new Map(ch),b=0;for(let j=0;j<l;j++){for(const u of old)m.set(F.mul(b,u),(a*j+ch.get(u))%ex);b=F.mul(b,k)}out.push(m)}
cur=out;generated=[...cur[0].keys()]
}
if(cur.length!==K.length)throw Error("characters");
return {ex,cur}
}
function phiPoly(n){let a=Array(n+1).fill(0n);a[n]=1n;a[0]=-1n;for(let d=1;d<n;d++)if(n%d===0){const b=phiPoly(d),q=Array(a.length-b.length+1).fill(0n);while(a.length>=b.length){let i=a.length-b.length,c=a[a.length-1];q[i]=c;for(let j=0;j<b.length;j++)a[i+j]-=c*b[j];while(a.length&&a[a.length-1]===0n)a.pop()}if(a.length)throw Error("poly division");a=q}return a}
function modPoly(a,b){a=a.slice();for(let i=a.length-1;i>=b.length-1;i--){let c=a[i];for(let j=0;j<b.length;j++)a[i-b.length+1+j]-=c*b[j]}return a.slice(0,b.length-1)}
function test(E,xs,ys,h){
let {F,G,toG,reps,ys:Y,map,H}=reduce(E,ys);let X=xs.map(x=>map[x]),r=X.length;
const free=dist(F.n,reps.flatMap(a=>reps.map(b=>F.co(a,b))));
let A=pow(F,free,h);
for(const x of X)A=conv(F,A,dist(F.n,reps.map(w=>F.co(x,w))));
for(const y of Y){let C=F.cl(y);if(new Set(C.map(z=>toG[z])).size!==C.length)throw Error("not bijective");A=conv(F,A,dist(F.n,C))}
let mu=1, mu0=1;for(const x of [...X,...Y]){mu=lcm(mu,G.ord(toG[x]));mu0=mu}
if(r)mu=lcm(mu,G.ord(toG[X.reduce((a,b)=>F.mul(a,b),0)]));
let D=r? BigInt(mu)**BigInt(2*h+r-1):BigInt(G.n)*BigInt(mu)**BigInt(2*h-2);
for(const y of Y)D*=BigInt(mu/gcd(mu,G.n/G.cl(toG[y]).length));
const derived=F.subgen(Array.from({length:F.n},(_,a)=>Array.from({length:F.n},(_,b)=>F.co(a,b))).flat());
const K0=F.C.filter(x=>derived.includes(x)), support=F.C.filter(x=>A[x]);
if(support.some(x=>!K0.includes(F.mul(F.inv[support[0]],x))))throw Error("coset");
const K0n=BigInt(K0.length);for(const k of F.C)if((A[k]*K0n)%D)throw Error("integer div");
const {ex,cur}=charsOfCenter(F),ph=phiPoly(ex);
for(const ch of cur){const f=zero(ex);for(const k of F.C)f[ch.get(k)]+=A[k];if(modPoly(f,ph).some(c=>c%D))throw Error("Fourier div")}
return {group:E.name,xs,ys,h,r,s:Y.length,mu,mu0,D:D.toString(),K:F.C.length,K0:K0.length,H:H.length,nonzero:support.length,total:F.C.reduce((s,k)=>s+A[k],0n).toString(),ns:F.C.map(k=>A[k].toString()),lost:F.C.some(k=>A[k]%D),checks:cur.length}
}
let fixtures=[], tests=0, qChecks=0, lost=[], productExtra=[], ambiguity=[],noncyclic=[];
for(const E of [dic(2),dic(3),dic(4),dic(5),dic(6),dic(7),dic(8),heis(2),heis(3),heis(5),prod(dic(2),dic(2))]){
const {Q:G,reps}=quotient(E,E.C), sel=[...new Set([0,...Array.from({length:Math.min(6,G.n)},(_,i)=>Math.floor((i+1)*(G.n-1)/Math.min(6,G.n))),...Array.from({length:G.n},(_,i)=>i).filter(i=>G.ord(i)===2).slice(0,4)])].map(i=>reps[i]);
for(let i=0;i<sel.length;i++)for(let j=0;j<sel.length;j++){
for(const [xs,ys,h] of [[[sel[i],sel[j]],[],0],[[sel[i]],[sel[j]],0],[[sel[i]],[],1],[[],[sel[i],sel[j]],1],[[sel[i],sel[j]],[sel[(i+j)%sel.length]],1]]){
let f=test(E,xs,ys,h);tests++;qChecks+=f.checks;if(f.lost)lost.push(f);if(f.mu>f.mu0)productExtra.push(f);if(f.H>1&&f.K>1)ambiguity.push(f);if(f.K===4&&E.name.includes("x"))noncyclic.push(f);if(fixtures.length<5)fixtures.push(f)
}}
}
console.log(JSON.stringify({tests,qChecks,lost:lost.slice(0,5),lostCount:lost.length,productExtra:productExtra.slice(0,3),productExtraCount:productExtra.length,ambiguity:ambiguity.filter(f=>f.nonzero>0).slice(0,2),noncyclic:noncyclic.filter(f=>f.nonzero>1).slice(0,2),fixtures},null,2));