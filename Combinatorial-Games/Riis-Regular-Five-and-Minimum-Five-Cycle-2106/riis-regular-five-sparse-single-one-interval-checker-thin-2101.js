function certifySingleOne(n,k,m,l,pn,pd,K=6,digits=75){
const C=10n**BigInt(digits),Z=()=>[0n,0n],I=x=>[BigInt(x)*C,BigInt(x)*C],add=(a,b)=>[a[0]+b[0],a[1]+b[1]],neg=a=>[-a[1],-a[0]],sub=(a,b)=>add(a,neg(b)),scale=(a,s)=>s>=0n?[a[0]*s,a[1]*s]:[a[1]*s,a[0]*s];
function fl(a,b){if(b<0n){a=-a;b=-b}if(a<0n)return -((-a+b-1n)/b);return a/b}
const ce=(a,b)=>-fl(-a,b),min=a=>a.reduce((x,y)=>x<y?x:y),max=a=>a.reduce((x,y)=>x>y?x:y);
function mul(a,b){if(a[0]>=0n&&b[0]>=0n)return[a[0]*b[0]/C,(a[1]*b[1]+C-1n)/C];let z=[a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]];return[fl(min(z),C),ce(max(z),C)]}
function div(a,b){if(b[0]<=0n&&b[1]>=0n)throw Error("interval division crosses zero");let F=[],E=[];for(let x of a)for(let y of b){F.push(fl(x*C,y));E.push(ce(x*C,y))}return[min(F),max(E)]}
function pow(a,n){if(n<0)return div(I(1n),pow(a,-n));let z=I(1n);while(n){if(n&1)z=mul(z,a);n=Math.floor(n/2);if(n)a=mul(a,a)}return z}
function geom(x,k){let P=I(1n),S=Z(),J=Z(),t=0;for(let b of k.toString(2)){J=add(J,mul(P,add(J,scale(S,BigInt(t)))));S=mul(S,add(I(1n),P));P=mul(P,P);t*=2;if(b==="1"){S=add(S,P);J=add(J,scale(P,BigInt(t)));P=mul(P,x);t++}}return [P,S,J]}
if(k<0||2*k>n-1||l<0||2*l>m-1)throw Error("invalid borders");
let p=div(I(pn),I(pd)),q=sub(I(1n),p),qi=div(I(1n),q),u=mul(p,pow(q,n-1)),v=mul(p,pow(q,m-1));
function H(n,k,u,z){let [P,S,J]=geom(mul(q,z),k),T=mul(mul(u,pow(qi,k)),pow(z,n-k));return [add(I(1n),mul(T,S)),mul(div(T,z),add(scale(S,BigInt(n-k)),J))]}
function Q(z){let [HV]=H(m,l,v,z);return add(mul(sub(I(1n),z),HV),mul(v,pow(z,m)))}
let M=Math.max(n,m)+2,R=div(I(M-1),I(M)),rinv=div(I(1n),R),Rpower=pow(rinv,M),normA=mul(u,sub(scale(pow(qi,k),2n),I(1n))),normB=mul(v,sub(scale(pow(qi,l),2n),I(1n))),rho=scale(mul(Rpower,[max([normA[0],normB[0]]),max([normA[1],normB[1]])]),BigInt(M));
if(rho[1]>=C)throw Error("Rouche bound not <1");
let a=C,b=C+2n*p[1];if(Q([a,a])[0]<=0n||Q([b,b])[1]>=0n||b>=rinv[0])throw Error("cannot isolate root");
while(b-a>10n**15n){let z=(a+b)/2n,s=Q([z,z]);if(s[0]>0n)a=z;else if(s[1]<0n)b=z;else throw Error("precision insufficient for bisection")}
let lam=[a,b],z=div(I(1n),lam),x=sub(lam,I(1n)),y=div(x,lam),[HV,dHV]=H(m,l,v,lam),[HU]=H(n,k,u,z),T=div(mul(y,HU),mul(u,pow(z,n))),pole=div(div(add(I(1n),z),add(I(1n),T)),add(sub(I(1n),scale(y,BigInt(m))),div(mul(x,dHV),HV)));
function choose(n,k){let z=1n;for(let i=1;i<=k;i++)z=z*BigInt(n-i+1)/BigInt(i);return z}
let inner=Z();
for(let a=0;a<=K;a++)for(let b=0;a+b<=K;b++){
let terms=[],maxi=-1;for(let i=0;i<=a;i++)for(let j=0;j<=b;j++){let idx=m*(b+1)-n-1-i*(n-k)-(a-i)*(n+1)-(b-j)-j*(l+1);if(idx<0)continue;let co=scale(mul(mul(mul(mul(mul(pow(u,a),pow(v,b)),pow(qi,k*i)),pow(p,a-i)),pow(mul(p,qi),b-j)),pow(pow(qi,l+1),j)),choose(a,i)*choose(b,j)*(j%2?-1n:1n));terms.push({idx,d:a+b+3-i-j,co});maxi=Math.max(maxi,idx)}
if(!terms.length)continue;
let L=Array(maxi+1).fill(0n),U=Array(maxi+1).fill(0n);L[0]=C;U[0]=C;
for(let j=0;j<a+b;j++){let t=j<a?q:qi;for(let i=1;i<=maxi;i++){L[i]+=t[0]*L[i-1]/C;U[i]+=(t[1]*U[i-1]+C-1n)/C}}
for(let d=1;d<=a+b+3;d++){for(let i=1;i<=maxi;i++){L[i]+=L[i-1];U[i]+=U[i-1]}for(let t of terms)if(t.d===d){let cc=[L[t.idx]+(t.idx?L[t.idx-1]:0n),U[t.idx]+(t.idx?U[t.idx-1]:0n)],val=mul(t.co,cc);inner=add(inner,(a+b)%2?val:neg(val))}}
}
let result=sub(add(pole,mul(mul(u,v),inner)),I(1n));
let tail=div(scale(mul(mul(mul(u,v),Rpower),pow(rho,K+1)),2n*BigInt(M)**3n*BigInt(K+2)),pow(sub(I(1n),rho),2));
result=[result[0]-tail[1],result[1]+tail[1]];
return {sign:result[0]>0n?1:result[1]<0n?-1:0,lower:result[0].toString(),upper:result[1].toString(),digits,K,rho:rho[1].toString(),tail:tail[1].toString(),rootWidth:(b-a).toString(),scaled:[Number(result[0])/Number(p[1]),Number(result[1])/Number(p[0])]};
}
// Node.js standalone exact integer interval certificate. scaled is approximate display only.

const N=7000,pn=625n,pd=7n*BigInt(N)**2n;
const L=Array.from({length:5},(_,i)=>{let n=23*N/28+i*N/25;return{n,k:2*N-2*n+20-5*i-i*i}});
let out=[];
for(let i=0;i<5;i++)for(let j=i+1;j<5;j++){
  let R=certifySingleOne(L[i].n,L[i].k,L[j].n,L[j].k,pn,pd,6,75);
  if(R.sign!==(j-i<=2?1:-1))throw Error("strict sign not certified");
  out.push({i,j,...R});
}
console.log(JSON.stringify({N,L,out},null,2));

