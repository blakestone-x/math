const gcd=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a};
const R=(a,b=1n)=>{a=BigInt(a);b=BigInt(b);if(!b)throw Error("zero denominator");if(b<0n){a=-a;b=-b}let g=gcd(a,b);return[a/g,b/g]},add=(a,b)=>R(a[0]*b[1]+a[1]*b[0],a[1]*b[1]),neg=a=>[-a[0],a[1]],sub=(a,b)=>add(a,neg(b)),mul=(a,b)=>R(a[0]*b[0],a[1]*b[1]),div=(a,b)=>R(a[0]*b[1],a[1]*b[0]),zero=()=>R(0),one=()=>R(1),eq=(a,b)=>a[0]===b[0]&&a[1]===b[1];
const N=36, V=()=>Array.from({length:N+1},zero), cv=(a,b)=>{let c=V();for(let i=0;i<=N;i++)for(let j=0;j<=N-i;j++)if(a[i][0]&&b[j][0])c[i+j]=add(c[i+j],mul(a[i],b[j]));return c},inv=a=>{let b=V();b[0]=div(one(),a[0]);for(let i=1;i<=N;i++){let c=zero();for(let j=1;j<=i;j++)c=add(c,mul(a[j],b[i-j]));b[i]=div(neg(c),a[0])}return b};
let art=V(),num=V(),den=V();for(let i=0;2*i<=N;i++)art[2*i]=R(1,2*i+1);num[0]=one();num[2]=R(-6);num[4]=one();den[0]=one();den[2]=R(3);den[4]=R(3);den[6]=one();let Gamma=cv(num,inv(cv(den,art)));
function bin(n,k){let c=1n;for(let i=1;i<=k;i++)c=c*BigInt(n-i+1)/BigInt(i);return c}
let fact=[1n],st=[[1n]];for(let j=1;j<=N;j++){fact[j]=fact[j-1]*BigInt(j);st[j]=Array(j+1).fill(0n);for(let h=0;h<=j;h++)st[j][h]=(st[j-1][h-1]||0n)-BigInt(j-1)*(st[j-1][h]||0n)}
let C=Array.from({length:N+1},(_,j)=>{let a=zero();for(let h=0;h<=j;h++)a=add(a,R(st[j][h],fact[j]*BigInt(h+1)));return a});
let d=Array.from({length:N+1},(_,j)=>{let a=(-2n)**BigInt(j)*bin(j+2,2);if(j>=1)a+=4n*(-2n)**BigInt(j-1)*bin(j+1,2);if(j>=2)a-=4n*(-2n)**BigInt(j-2)*bin(j,2);return a});
let g=Array.from({length:N+1},(_,j)=>{let a=zero();for(let p=0;p<=j;p++)a=add(a,mul(R(d[j-p]*4n**BigInt(p)),C[p]));return a});
function coeffClosed(n,r){let a=zero();for(let j=0;j<=n;j++){let b=0n;for(let i=0;i<=n-j;i++){let m=n-j-i;b+=((-1n)**BigInt(m))*bin(r-2*j,m)*bin(-r,i)}a=add(a,mul(g[j],R(b)))}return a}
function coeffDirect(n,r){let a=zero();for(let j=0;j<=n;j++){let b=0n;for(let i=0;i<=n-j;i++){let m=n-j-i;b+=((-1n)**BigInt(m))*bin(r,m)*bin(-r,i)}a=add(a,mul(Gamma[j],R(b)))}return a}
function E(k,l,cf){if(!k||!l)return zero();if(k>l)[k,l]=[l,k];let q=k===l?sub(cf(2*k,0),R(2)):sub(cf(l+k,l-k),cf(l-k,l+k));return mul(R((-1n)**BigInt(l),2),q)}
// Series w(y)=-v(-y) solves w=y+yw+w², w0=0.
let w=V();for(let i=1;i<=N;i++){let a=i===1?one():zero();a=add(a,w[i-1]);for(let j=1;j<i;j++)a=add(a,mul(w[j],w[i-j]));w[i]=a}
let v=w.map(neg),vv=cv(v,v);
// H(v)=vG(v)=Gamma(v)(1+v²). Compose its power series with v.
let H=cv(Gamma,(()=>{let x=V();x[0]=x[2]=one();return x})()),comp=V(),pow=V();pow[0]=one();
for(let j=0;j<=N;j++){for(let i=0;i<=N;i++)if(H[j][0]&&pow[i][0])comp[i]=add(comp[i],mul(H[j],pow[i]));pow=cv(pow,v)}
let vDiv=V();for(let i=0;i<N;i++)vDiv[i]=v[i+1];let yG=cv(comp,inv(vDiv)); // y*G(v(-y)).
let F=V();for(let i=1;i<N;i++)F[i]=add(mul(R(1,2),yG[i+1]),i===1?R(1,2):zero());
if(!eq(yG[0],R(-1))||!eq(yG[1],R(2)))throw Error("principal terms");
let count=0,first=0,harm=0;for(let l=1;l<N-1;l++){if(!eq(F[l],E(1,l,coeffDirect)))throw Error("first row "+l);first++}
for(let k=1;k<N;k++)for(let l=1;k+l<=N;l++){let e=E(k,l,coeffDirect);if(!eq(e,E(k,l,coeffClosed)))throw Error("closed sum");count++;if(k+l<N){let rhs=add(add(E(k-1,l,coeffDirect),E(k+1,l,coeffDirect)),add(E(k,l-1,coeffDirect),E(k,l+1,coeffDirect)));if(!eq(mul(R(4),e),rhs))throw Error("harmonic");harm++}}
console.log({N,count,first,harm,example:[E(1,1,coeffDirect).map(String),E(1,2,coeffDirect).map(String),E(2,2,coeffDirect).map(String)]});
