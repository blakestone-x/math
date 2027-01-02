// Exact rational-complex block positivity diagnostic for the tensor-span lemma.
// This is a regression on explicit rational unit vectors, not a substitute for the proof.
const abs=x=>x<0n?-x:x,gcd=(a,b)=>{a=abs(a);b=abs(b);while(b){[a,b]=[b,a%b]}return a}
function R(n,d=1n){n=BigInt(n);d=BigInt(d);if(!d)throw Error("zero denominator");if(d<0n){n=-n;d=-d}let g=gcd(n,d);return [n/g,d/g]}
const radd=(a,b)=>R(a[0]*b[1]+b[0]*a[1],a[1]*b[1]),rneg=a=>[-a[0],a[1]],rsub=(a,b)=>radd(a,rneg(b)),rmul=(a,b)=>R(a[0]*b[0],a[1]*b[1]),rdiv=(a,b)=>R(a[0]*b[1],a[1]*b[0]),zero=R(0),one=R(1)
const C=(a=zero,b=zero)=>[a,b],cadd=(a,b)=>C(radd(a[0],b[0]),radd(a[1],b[1])),cneg=a=>C(rneg(a[0]),rneg(a[1])),csub=(a,b)=>cadd(a,cneg(b)),cc=a=>C(a[0],rneg(a[1])),cmul=(a,b)=>C(rsub(rmul(a[0],b[0]),rmul(a[1],b[1])),radd(rmul(a[0],b[1]),rmul(a[1],b[0]))),cs=(a,t)=>C(rmul(a[0],t),rmul(a[1],t)),cz=a=>a[0][0]===0n&&a[1][0]===0n;
function cpow(a,m){let r=C(one);for(;m;m>>=1,a=cmul(a,a))if(m&1)r=cmul(r,a);return r}
function dot(u,v){let r=C();for(let i=0;i<u.length;i++)r=cadd(r,cmul(cc(u[i]),v[i]));return r}
function psd(M){M=M.map(row=>row.slice());let n=M.length;for(let k=0;k<n;k++){let p=-1;for(let i=k;i<n;i++){if(M[i][i][1][0]!==0n||M[i][i][0][0]<0n)return false;if(M[i][i][0][0]>0n){p=i;break}}if(p<0){for(let i=k;i<n;i++)for(let j=k;j<n;j++)if(!cz(M[i][j]))return false;return true}
if(p!==k){[M[k],M[p]]=[M[p],M[k]];for(let row of M)[row[k],row[p]]=[row[p],row[k]]}
let d=M[k][k][0];for(let i=k+1;i<n;i++)for(let j=k+1;j<n;j++)M[i][j]=csub(M[i][j],cs(cmul(M[i][k],M[k][j]),rdiv(one,d)));
}return true}
function S(a,b,c){ // stereographic rational point on S^3, interpreted as C^2
let a0=BigInt(a),b0=BigInt(b),c0=BigInt(c),z=a0*a0+b0*b0+c0*c0, den=z+1n;
return [C(R(2n*a0,den),R(2n*b0,den)),C(R(2n*c0,den),R(1n-z,den))]}
function gram(U,W,r,t){return U.map((u,i)=>U.map((v,j)=>{let a=dot(u,v);return cmul(cmul(cpow(a,r),cpow(cc(a),t)),dot(W[i],W[j]))}))}
let ntest=0,singular=0,seed=1234567;
function rnd(){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%13-6}
for(let s=1;s<=4;s++)for(let L of [2,4])for(let trial=0;trial<8;trial++){
let h=1+trial%s,g=1+(trial+1)%s;let U=Array.from({length:h+g},()=>S(rnd(),rnd(),rnd())),W=Array.from({length:h+g},()=>S(rnd(),rnd(),rnd()));
if(trial%3===0&&h>1){U[1]=U[0];W[1]=W[0];singular++}
let k=s*s*L,r=(trial+k)% (k+1),t=k-r+trial%2;
let G=gram(U,W,r,t);let lam=zero;
for(let i=0;i<h;i++)for(let j=h;j<h+g;j++){let a=dot(U[i],U[j]);let a2=radd(rmul(a[0],a[0]),rmul(a[1],a[1])),v=one;for(let z=0;z<L/2;z++)v=rmul(v,a2);lam=radd(lam,v)}
let M=G.map((row,i)=>row.map((a,j)=>(i<h)===(j<h)?cs(a,lam):a));if(!psd(M))throw Error("block bound failed "+[s,L,trial]);ntest++;
}
console.log("PASS",ntest,"exact rational-complex block PSD tests; repeated generator tests",singular);
