function add(a,b,w=1n){let c=Array(Math.max(a.length,b.length)).fill(0n);for(let i=0;i<c.length;i++)c[i]=(a[i]||0n)+w*(b[i]||0n);return c}function shift(a){return [0n,...a]}function pair(a,b,c,d){let f=[1n],g=[0n];for(let [n,w] of [[a,0n],[b,1n],[c,0n],[d,1n]])for(let k=0;k<n;k++)[f,g]=[add(shift(f),g,-w*w),add(add(shift(g),f),g,2n*w)];return {a,b,c,d,f,g}}
function gcd(a,b){return b===0n?(a<0n?-a:a):gcd(b,a%b)}
function rat(p,q){if(!q)throw Error("denom");let g=gcd(p,q)*(q<0n?-1n:1n);return [p/g,q/g]}
let total=0,hits=0,pred=0,params=new Set;
for(let n=6;n<=23;n++){let byE=new Map;for(let a=2;a<=n-3;a++)for(let b=1;b<=n-a-2;b++)for(let c=1;c<=n-a-b-1;c++){let d=n-a-b-c;let x=pair(a,b,c,d),key=(x.f[n-2])+":"+String(b+d);if(!byE.has(key))byE.set(key,[]);byE.get(key).push(x)}for(let vals of byE.values())for(let i=0;i<vals.length;i++)for(let j=i+1;j<vals.length;j++){let x=vals[i],y=vals[j];let p=0n,q=0n,ok=true;for(let k=0;k<=n;k++){let df=(x.f[k]||0n)-(y.f[k]||0n),dg=(x.g[k]||0n)-(y.g[k]||0n);if(!df&&!dg)continue;if(!df||!dg){ok=false;break}if(!q){p=df;q=dg}else if(p*dg!==q*df){ok=false;break}}if(ok&&q){[p,q]=rat(p,q);if(2n*p===-q||p===-q||p===0n)continue;hits++;params.add(String(p)+"/"+String(q))}
let expected=(x.c!==y.b && (x.a-1)*y.b===x.c*y.d && (y.a-1)*y.b===x.c*x.d);if(expected)pred++;
if(expected!==Boolean(ok&&q))throw Error("classification mismatch "+JSON.stringify([x.a,x.b,x.c,x.d,y.a,y.b,y.c,y.d,expected,ok,String(p),String(q)]));
if(expected){let [pp,qq]=rat(BigInt(y.b),BigInt(x.c-y.b));if(pp!==p||qq!==q)throw Error("parameter mismatch");}total++;}}
console.log({total,hits,pred,params:[...params].sort()});
let crossTests=0,crossHits=0,sameClassTests=0,sameClassHits=0;
for(let n=2;n<=23;n++){
 let list=[pair(1,n-1,0,0)];
 list[0].kind=1;
 for(let c=2;c<n;c++){let x=pair(c,n-c,0,0);x.kind=2;list.push(x)}
 for(let a=1;a<=n-3;a++)for(let b=1;b<=n-a-2;b++)for(let c=1;c<=n-a-b-1;c++){let x=pair(a,b,c,n-a-b-c);x.kind=a===1?3:4;list.push(x)}
 let byE=new Map;for(let x of list){let key=String(x.f[n-2]);if(!byE.has(key))byE.set(key,[]);byE.get(key).push(x)}
 for(let vals of byE.values())for(let i=0;i<vals.length;i++)for(let j=i+1;j<vals.length;j++){let x=vals[i],y=vals[j],p=0n,q=0n,ok=true;
 if(x.kind===y.kind)sameClassTests++;else crossTests++;
 for(let k=0;k<=n;k++){let df=(x.f[k]||0n)-(y.f[k]||0n),dg=(x.g[k]||0n)-(y.g[k]||0n);if(!df&&!dg)continue;if(!df||!dg){ok=false;break}if(!q){p=df;q=dg}else if(p*dg!==q*df){ok=false;break}}
 if(!ok||!q)continue;[p,q]=rat(p,q);if(2n*p===-q||p===-q||p===0n)continue;
 if(x.kind!==4||y.kind!==4)throw Error("unexpected cross-class or small-class parameter");sameClassHits++;
 }}
if(sameClassHits!==hits||crossHits!==0)throw Error("wrong expanded count");
console.log({crossTests,crossHits,sameClassTests,sameClassHits});
