// Independent exact paired exterior sum, including early forgetting and arbitrary signed integer weights.
const fail=(...a)=>{throw Error(a.join(" "))};
function sign(a,b){let p=0;while(a){let bit=a&-a;a-=bit;let y=b&(bit-1);while(y){p^=1;y-=y&-y}}return p?-1n:1n}
function add(map,key,w){map.set(key,(map.get(key)||0n)+w)}
function mul(A,B){let out=new Map;for(let [a,u]of A)for(let [b,v]of B)if(!(a&b))add(out,a|b,u*v*sign(a,b));return out}
function direct(n,E){let ans=Array(n).fill(0n);for(let b=0;b<2**E.length;b++){let T=E.filter((e,i)=>(b>>i)&1);if(T.length!=n-1)continue;let p=[...Array(n).keys()];function rt(x){return p[x]==x?x:rt(p[x])};let good=true,weight=1n;for(let [i,j,w]of T){let u=rt(i),v=rt(j);if(u==v){good=false;break}p[u]=v;weight*=w}if(!good)continue;for(let q=0;q<2**T.length;q++){let seen=0,k=0;good=true;for(let i=0;i<T.length;i++)if((q>>i)&1){let m=(1<<T[i][0])|(1<<T[i][1]);if(seen&m){good=false;break}seen|=m;k++}if(good)ans[k]+=weight}}return ans}
function ext(n,E,early){let root=0,pair=v=>v==root?0:3<<(2*(v-1)),bar=v=>v==root?0:1<<(2*(v-1)),psi=v=>v==root?0:2<<(2*(v-1));let table=new Map([["0,0",new Map([[0,1n]])]]);function update(dst,key,P,scale=1n){if(!dst.has(key))dst.set(key,new Map);for(let [m,x]of P)add(dst.get(key),m,x*scale)}function forget(v){let next=new Map,bits=pair(v);for(let [key,P]of table){let [q,k]=key.split(",").map(Number),R=new Map;for(let [m,x]of P)if((m&bits)==bits)add(R,m^bits,x);update(next,[q&~(1<<v),k].join(),R)}table=next}
let forgotten=new Set;
for(let e=0;e<E.length;e++){let [u,v,w]=E[e],A=new Map,B=new Map;if(bar(u)){A.set(bar(u),1n);B.set(psi(u),1n)}if(bar(v)){A.set(bar(v),-1n);B.set(psi(v),-1n)}let C=mul(A,B),next=new Map;
for(let [key,P]of table){let [q,k]=key.split(",").map(Number);update(next,key,P);let R=mul(P,C);update(next,key,R,w);let m=(1<<u)|(1<<v);if(!(q&m))update(next,[q|m,k+1].join(),R,w)}table=next;
if(early)for(let i=0;i<n;i++)if(!forgotten.has(i)&&!E.slice(e+1).some(([u,v])=>u==i||v==i)){forget(i);forgotten.add(i)}
}for(let i=0;i<n;i++)if(!forgotten.has(i))forget(i);let ans=Array(n).fill(0n);for(let [key,P]of table){let k=Number(key.split(",")[1]);ans[k]+=P.get(0)||0n}return ans}
let checks=0;for(let n=1;n<=4;n++){let E=[];for(let u=0;u<n;u++)for(let v=0;v<u;v++)E.push([u,v,BigInt(1+(u*7+v*3)%5)*((u+v)%2?-1n:1n)]);for(let b=0;b<2**E.length;b++){let G=E.filter((e,i)=>(b>>i)&1),want=direct(n,G).join();for(let early of [false,true]){if(ext(n,G,early).join()!=want)fail(n,b,early);checks++}}}console.log("PASS paired determinant-square weighted exterior, end and early forget:",checks);
