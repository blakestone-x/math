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
let shapes=[],checks=0,positive=0,binaryChecks=0,binaryPositive=0;
for(let n=2;n<=13;n++){let F=field(n);for(let k=1;k<n;k++)if(gcd(k,n)===1){let e=-(2**k+1);for(let t=2;t<F.N;t++){let a=F.pow(t,e),b=F.pow(t^1,e),got=a!==1&&b!==1&&a!==b&&(a^b)===1,want=F.pow(t,8)===t;if(got!==want)throw Error(JSON.stringify({n,k,t,a,b,got,want}));binaryChecks++;if(got)binaryPositive++;}}}
for(let [q,n] of [[4,3],[4,4],[4,5],[8,3],[8,4],[8,5]]){let F=field(Math.log2(q)*n),ks=[];for(let k=1;k<n;k++)if(gcd(k,n)===1)ks.push(k);
let maps=ks.map(k=>Array.from({length:F.N},(_,x)=>F.pow(x,-(q**k+1))));
for(let r=2;r<=Math.min(n,q/2);r++){let Ucount=0,Y=0;normalized(F,q,n,r,(U,base)=>{Ucount++;let want=(r%2===1&&n%r===0&&U.every(t=>F.pow(t,q**r)===t))||(r===2&&n%3===0&&U.every(t=>F.pow(t,q**3)===t));
for(let i=0;i<ks.length;i++){let got=isSub(U.map(t=>maps[i][t]),base,F,q**r);if(got!==want)throw Error(JSON.stringify({q,n,r,k:ks[i],U,got,want}));checks++;if(got){positive++;Y++}}});shapes.push({q,n,r,Ucount,k:ks.length,positive:Y})}}
console.log(JSON.stringify({checks,positive,binaryChecks,binaryPositive,shapes}));
