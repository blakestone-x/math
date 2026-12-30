function check(p,e){
const n=2*e,q=p**e,K=q*q,M=2*(q+1),P=p**(n-1);
function add(x,y){let z=0,s=1;for(let i=0;i<n;i++,s*=p){z+=((x%p+y%p)%p)*s;x=Math.floor(x/p);y=Math.floor(y/p)}return z}
function scale(x,a){let z=0,s=1;for(let i=0;i<n;i++,s*=p){z+=((x%p*a)%p)*s;x=Math.floor(x/p)}return z}
let exp,log,poly;
for(let b=1;b<K;b++){if(b%p===0)continue;
 let ex=[1],seen=new Int32Array(K).fill(-1);seen[1]=0;
 let x=1;for(let k=1;k<K-1;k++){let carry=Math.floor(x/P);x=add((x%P)*p,scale(b,(p-carry)%p));if(x===0||seen[x]>=0)break;seen[x]=k;ex.push(x)}
 if(ex.length===K-1){let carry=Math.floor(x/P);if(add((x%P)*p,scale(b,(p-carry)%p))!==1)throw Error("not cyclic"); exp=ex;log=seen;poly=b;break}
}
if(!exp)throw Error("primitive failure");
const ep=(v)=>exp[((v%(K-1))+(K-1))%(K-1)];
const F=[0,...Array.from({length:q-1},(_,i)=>ep(i*(q+1)))];
const f=[];for(let i=0;i<M;i++){let sum=q;
 for(const u of F){let c=add(ep(i),u===0?0:ep(1+2*log[u]));sum+=c===0?0:log[c]%2===0?1:-1;}
 if(sum%2!==0)throw Error("odd count");f.push(sum/2)}
if(f.reduce((a,b)=>a+b,0)!==q*q+q+1)throw Error("row sum");
for(let d=0;d<M;d++){let s=0;for(let k=0;k<M;k++)s+=f[k]*f[(k+d)%M];
 if(s!==((q+1)*(q*q+1)/2+(d===0?q*q:0)))throw Error("product "+d)}
const support=[];for(let h=0;h<M;h++){let s=0;for(let j=0;j<M;j++)s=add(s,scale(ep(-h*j*(q-1)/2),f[j]%p));if(s!==0)support.push(h)}
const a=(p-1)/2,L=[0];for(let i=0;i<e;i++){let T=[...L];for(let d=1;d<=a;d++)for(const l of T)L.push(l+d*p**i)}
const expected=[0,...L.sort((x,y)=>x-y).map(l=>2*l+1)];
if(support.join()!=expected.join())throw Error("support "+support+" vs "+expected);
return {p,e,q,primitivePolynomialLowerCoefficients:poly,characterValues:M*q,matrixEntries:M*M,FourierEntries:M*M,support};
}
const report=[[3,1],[5,1],[3,2],[5,2],[3,3],[7,2],[3,4],[11,2],[5,3]].map(x=>check(...x));console.log(JSON.stringify(report));
