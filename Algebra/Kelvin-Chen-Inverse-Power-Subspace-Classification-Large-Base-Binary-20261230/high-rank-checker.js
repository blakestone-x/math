function gcd(a,b){while(b){[a,b]=[b,a%b]}return a}
function pf(n){let p=[];for(let i=2;i*i<=n;i++)if(n%i===0){p.push(i);while(n%i===0)n/=i}if(n>1)p.push(n);return p}
function deg(a){return 31-Math.clz32(a)}
function modpoly(a,b){let d=deg(b);while(a&&deg(a)>=d)a^=b<<(deg(a)-d);return a}
function pgcd(a,b){while(b){let r=modpoly(a,b);a=b;b=r}return a}
function field(m){let N=1<<m,poly=0;function mulraw(a,b,p){let r=0;while(b){if(b&1)r^=a;b>>>=1;a<<=1;if(a&N)a^=p}return r}
for(let p=N+1;p<2*N;p+=2){let x=2,ok=true,tests=new Set(pf(m).map(i=>m/i));for(let j=1;j<=m;j++){x=mulraw(x,x,p);if(tests.has(j)&&pgcd(x^2,p)!==1){ok=false;break}}if(ok&&x===2){poly=p;break}}if(!poly)throw Error("no irreducible "+m);
let ord=N-1,powers=pf(ord);function powraw(a,e){let r=1;while(e){if(e&1)r=mulraw(r,a,poly);e>>>=1;a=mulraw(a,a,poly)}return r}let g=2;while(powers.some(p=>powraw(g,ord/p)===1))g++;
let exp=Array(2*ord),log=Array(N).fill(-1),x=1;for(let j=0;j<ord;j++){if(log[x]!==-1)throw Error("primitive");exp[j]=exp[j+ord]=x;log[x]=j;x=mulraw(x,g,poly)}if(x!==1)throw Error("cycle");
return {N,poly,mul:(a,b)=>a&&b?exp[log[a]+log[b]]:0,pow:(a,e)=>a?exp[((log[a]*e)%ord+ord)%ord]:0}}
function spans(basis,base,F){let S=[0];for(let x of basis){let Z=[];for(let a of base){let u=F.mul(a,x);for(let v of S)Z.push(v^u)}S=Z;}return S}
function isSub(values,base,F,size){let S=new Set([0]),seen=new Set();for(let val of values){seen.add(val);if(!S.has(val)){if(S.size*base.length>size)return false;let old=[...S];for(let a of base)if(a){let u=F.mul(a,val);for(let v of old)S.add(v^u)}}}return seen.size===size&&S.size===size}
function* combos(n,k,a=[]){if(!k){yield a;return}for(let j=a.length?a[a.length-1]+1:0;j<=n-k;j++)yield* combos(n,k-1,[...a,j])}
function normalized(F,q,n,r,visit){let base=[];for(let x=0;x<F.N;x++)if(x===F.pow(x,q))base.push(x);if(base.length!==q)throw Error("base");let powers=[1];for(let j=1;j<n;j++)powers.push(F.mul(powers[j-1],2));
for(let pivs of combos(n-1,r-1)){let R=pivs.map(p=>powers[p+1]),free=[];for(let i=0;i<pivs.length;i++)for(let j=pivs[i]+1;j<n-1;j++)if(!pivs.includes(j))free.push([i,j]);
function rec(a){if(a===free.length){let S=spans([1,...R],base,F);if(new Set(S).size!==q**r)throw Error("basis");visit(S,base);return}let [i,j]=free[a];for(let c of base){let z=F.mul(c,powers[j+1]);R[i]^=z;rec(a+1);R[i]^=z}}
rec(0)}}

let count=0,boundary=0,pm2=0,ordinary=0;
const wt=x=>{let s=0;while(x){x&=x-1n;s++}return s};
for(let n=5;n<=101;n+=2){let N=(1n<<BigInt(n))-1n,c=(n-1)/2;for(let k=1;k<n;k++){if(gcd(k,n)!==1)continue;let e=(1n<<BigInt(k))+1n,m=0n;for(let j=1;j<c;j++){m|=1n<<BigInt(((j-1)*k)%n);let cc=j;let w=wt((e*m)%N);if(w>cc+1 || n-w<=cc)throw Error(JSON.stringify({n,k,cc,w}));count++}
m|=1n<<BigInt(((c-1)*k)%n);let w=wt((e*m)%N),expected=k===2||k===n-2;if((w===c+1)!==expected)throw Error(JSON.stringify({n,k,w,expected}));boundary++;if(expected)pm2++;
}if(c>=3){let m=(1n<<BigInt(c))-1n;if(wt((5n*m)%N)!==c)throw Error("ordinary");ordinary++;}}
const F=field(5);let n5pairs=0;
for(let a=1;a<F.N;a++)for(let b=1;b<F.N;b++)if(a!==b){let c=a^b^F.pow(F.mul(a,b),16);if(c===0)throw Error("zero coeff");n5pairs++}
console.log({count,boundary,pm2,ordinary,n5pairs});
