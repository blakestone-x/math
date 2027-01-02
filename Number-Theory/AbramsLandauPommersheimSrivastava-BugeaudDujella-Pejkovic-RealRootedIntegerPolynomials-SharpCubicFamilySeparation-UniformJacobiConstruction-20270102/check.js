// Exact Sturm and rational-gap regression of the all-real Jacobi families.
function abs(x){return x<0n?-x:x}
function gcd(a,b){a=abs(a);b=abs(b);while(b){let t=a%b;a=b;b=t}return a}
function trim(a){while(a.length>1&&!a.at(-1))a.pop();return a}
function norm(a){a=trim(a);let g=a.reduce((s,x)=>gcd(s,x),0n);return g?a.map(x=>x/g):a}
function add(a,b){let c=Array(Math.max(a.length,b.length)).fill(0n);for(let i=0;i<a.length;i++)c[i]+=a[i];for(let i=0;i<b.length;i++)c[i]+=b[i];return trim(c)}
function neg(a){return a.map(x=>-x)}
function mul(a,b){let c=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return trim(c)}
function pow(a,k){let r=[1n];while(k--)r=mul(r,a);return r}
function prem(a,b){let r=a.slice(),s=b.at(-1)<0n?-1n:1n,L=abs(b.at(-1));while(r.length>=b.length&&r.some(x=>x!==0n)){let k=r.length-b.length,z=r.at(-1)*s;r=r.map(x=>L*x);for(let i=0;i<b.length;i++)r[k+i]-=z*b[i];r=norm(r)}return trim(r)}
function sturm(p){let s=[norm(p),norm(p.slice(1).map((x,i)=>x*BigInt(i+1)))];while(s.at(-1).some(x=>x!==0n)){let r=norm(neg(prem(s.at(-2),s.at(-1))));if(!r.some(x=>x!==0n))break;s.push(r)}return s}
function sign(x){return x<0n?-1:x>0n?1:0}
function variation(a){a=a.filter(Boolean);return a.reduce((s,x,i)=>s+(i>0&&a[i-1]!==x),0)}
function count(s,where){return variation(s.map(p=>where===0?sign(p[0]):sign(p.at(-1))*(where===-1&&p.length%2===0?-1:1)))}
function evalQ(p,u,v){let r=p.at(-1),q=v;for(let i=p.length-2;i>=0;i--){r=r*u+p[i]*q;q*=v}return r}
function height(p){return p.reduce((s,x)=>abs(x)>s?abs(x):s,0n)}
function transform(p){let d=p.length-1,r=[0n];for(let i=0;i<=d;i++){let q=pow([4n,-4n],d-i).map(x=>x*p[i]);r=add(r,[...Array(i).fill(0n),...q])}return r}
let general=0,monic=0;
for(let a of [2n,3n,5n,10n])for(let d=2;d<=14;d++){
 let j=d-1,p0=[-1n],p1=[-1n,a];for(let k=2;k<=j;k++){let z=add(p1,mul([0n,0n,-1n],p0));p0=p1;p1=z}
 let Q=a*a+1n,f=mul([-a,Q],p1),P=transform(f),S=sturm(P);
 if(P.length!==d+1||S.at(-1).length!==1||count(S,0)-count(S,1)!==d||height(P)>2n**BigInt(4*d)*a**3n)throw Error("general");
 if(evalQ(p1,a,Q)!== -1n)throw Error("anchor numerator");
 let D=a**BigInt(2*j+1);
 if(evalQ(p1,a*D+Q,Q*D)<=0n)throw Error("gap sign");
 general++;
}
let c=17n,C=38n;
for(let b of [136n,153n,170n,340n])for(let k=1;k<=9;k++){
 let A=[c,c,2n],K=[b+c,-(b*b/c+b-1n),1n],p0=[1n],p1=[c,-b,1n],p2=p1.slice();
 let identity=add(add(mul(p1,add(A,neg(p1))),[0n,0n,0n,0n,-1n]),neg(mul([0n,c],K)));
 if(identity.some(x=>x!==0n))throw Error("anchor identity");
 for(let i=2;i<=k;i++){let z=add(mul(A,p1),mul([0n,0n,0n,0n,-1n],p0));p0=p1;p1=z}
 let P=mul(K,p1),d=2*k+2,S=sturm(P);
 if(P.length!==d+1||P.at(-1)!==1n||S.at(-1).length!==1||count(S,-1)-count(S,1)!==d||height(P)>2n*b**3n*C**BigInt(k))throw Error("monic roots");
 let gnum=8n*c*c*(2n*c)**BigInt(2*k-1),gden=b**BigInt(4*k+1);
 // Dyadic enclosure of the smaller positive anchor, finer than gap / 8.
 let lo=0n,hi=1n,D=1n;while(8n*gden>=gnum*D){lo*=2n;hi*=2n;D*=2n;let mid=(lo+hi)/2n;if(evalQ(K,mid,D)>0n)lo=mid;else hi=mid}
 if(evalQ(p1,lo,D)<=0n||evalQ(p1,hi*gden+gnum*D,D*gden)>=0n)throw Error("monic gap sign");
 monic++;
}
console.log("PASS",{general,monic});