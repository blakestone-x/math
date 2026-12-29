let P=5041;let prime=p=>{for(let j=2;j*j<=p;j++)if(p%j===0)return false;return true};while(!prime(P))P+=2520;
const mod=x=>((x%P)+P)%P;const power=(a,k)=>{let v=1;for(;k;k=Math.floor(k/2),a=mod(a*a))if(k%2)v=mod(v*a);return v};const inv=x=>power(x,P-2);
let root=2,divs=[],tmp=P-1;for(let q=2;q<=tmp;q++)if(tmp%q===0){divs.push(q);while(tmp%q===0)tmp/=q}while(divs.some(q=>power(root,(P-1)/q)===1))root++;
const comps=n=>n===0?[[]]:Array.from({length:n},(_,i)=>i+1).flatMap(i=>comps(n-i).map(t=>[i,...t]));
function add(a,b){let r=Array(Math.max(a.length,b.length)).fill(0);for(let i=0;i<r.length;i++)r[i]=mod((a[i]||0)+(b[i]||0));return r}
function mul(a,b){let r=Array(a.length+b.length-1).fill(0);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)r[i+j]=mod(r[i+j]+a[i]*b[j]);return r}
function sc(a,c){return a.map(x=>mod(x*c))}
function set(M,k,v){M.set(k,add(M.get(k)||[0],v))}
const key=a=>a.join(",");
const Y={};for(let j=1;j<=9;j++){Y[j]=new Map();for(const b of comps(j)){let s=b.length%2?1:-1, poly=Array(b[0]+1).fill(0);poly[0]=mod(-s);poly[b[0]]=mod(s);Y[j].set(key(b),poly)}}
function multiply(A,B){let C=new Map();for(const [a,x]of A)for(const[b,y]of B)set(C,a?(b?a+","+b:a):b,mul(x,y));return C}
function G(beta,z,m){let dp=Array(beta.length+1).fill(0);dp[0]=1;for(let a=m-1;a>=0;a--)for(let j=beta.length;j>=1;j--)dp[j]=mod(dp[j]+dp[j-1]*power(z,a*beta[j-1]));return dp[beta.length]}
function interpolate(xs,ys){let f=Array(xs.length).fill(0);for(let i=0;i<xs.length;i++){let p=[1],d=1;for(let j=0;j<xs.length;j++)if(j!==i){p=mul(p,[mod(-xs[j]),1]);d=mod(d*(xs[i]-xs[j]))}f=add(f,sc(p,mod(ys[i]*inv(d))))}return f}
let generators=0,terms=0,coeffs=0;
for(let j=1;j<=9;j++){let xs=Array.from({length:j},(_,i)=>power(root,(P-1)/j*i));if(new Set(xs).size!==j)throw Error("roots");let orders=xs.map(z=>{let m=1;while(power(z,m)!==1)m++;return m});let rem=new Map([...Y[j]].map(([k,v])=>[k,v.slice()]));
for(const beta of comps(j).filter(b=>b.length>=2)){let ys=xs.map((z,i)=>mod(-G(beta,z,orders[i])*inv(orders[i]))),f=interpolate(xs,ys);let prod=new Map([["",[1]]]);for(const b of beta)prod=multiply(prod,Y[b]);for(const [k,v]of prod)set(rem,k,sc(mul(f,v),-1));terms++}
for(const [k,v] of rem){let a=v.slice();for(let d=a.length-1;d>=j;d--){a[d-j]=mod(a[d-j]+a[d]);a[d]=0}if(a.some(x=>x!==0))throw Error("remainder");coeffs+=v.length}
let lead=rem.get(String(j));if(lead[0]!==P-1||lead[j]!==1||lead.slice(1,j).some(x=>x!==0))throw Error("leading");generators++}
console.log(JSON.stringify({p:P,root,generators,terms,coeffs}));
