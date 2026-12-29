// Exact BigInt polynomial construction of fixed-order CUE fields, k=1,2, t=4..10.
// Use a sign-reversal-equivariant single high slot; equivalent to allocating
// evenly over high slots but keeps coefficients integral. No floating arithmetic.
function key(a){return [...a].sort((a,b)=>a-b).join(",")}
function arr(k){return k===""?[]:k.split(",").map(Number)}
function add(p,k,v){if(!v)return;let w=(p.get(k)||0n)+v;if(w)p.set(k,w);else p.delete(k)}
function hAdd(deg,j,s,c){if(!deg.has(j))deg.set(j,new Map());add(deg.get(j),key(s),c)}
function main(h,l){let p=new Map;for(let [j,js] of h[l-1]||[])if(j)for(let [s,c] of js)add(p,key([...arr(s),-j]),-BigInt(Math.sign(j))*c);
for(let [j,js] of h[l-2]||[])if(j)for(let [s,c] of js)for(let a=1;a<Math.abs(j);a++)add(p,key([...arr(s),-Math.sign(j)*a,-j+Math.sign(j)*a]),-BigInt(Math.sign(j))*c);return p}
function derivative(h,l){let p=new Map;for(let D of [l,l+1])for(let [j,js] of h[D]||[])for(let [s,c] of js){let a=arr(s);for(let i=0;i<a.length;i++){let v=a[i]-j;if((D===l&&v!==0)||(D===l+1&&v===0)){let b=a.filter((_,q)=>q!==i);if(v)b.push(v);add(p,key(b),BigInt(a[i])*c)}}}return p}
function low(h,D,k){let z=h[D];for(let j=-k;j<=k;j++)for(let [r,rs] of h[D-1])if(j!==r)for(let [s,c] of rs)hAdd(z,j,[...arr(s),j-r],-c)}
function construct(k,L,eta,prev){let h=Array.from({length:L+2},()=>new Map);if(eta)hAdd(h[0],0,[],1n);let count=0;for(let D=1;D<=L+1;D++){low(h,D,k);let l=D+1;if(l<3||l>L)continue;let want=prev?derivative(prev,l):new Map;for(let [s,c] of main(h,l))add(want,s,c);
for(let [s,c] of want){let a=arr(s);let hs=a.filter(x=>Math.abs(x)>k);if(!hs.length)throw Error("low "+k+" L"+L+" degree"+l+" "+s+" "+c);let neg=key(a.map(x=>-x));if(s===neg)throw Error("self odd");
let r=s<neg?hs[0]:hs[hs.length-1];let i=a.indexOf(r);a.splice(i,1);hAdd(h[D],-r,a,-BigInt(Math.sign(r))*c);count++}
let check=prev?derivative(prev,l):new Map;for(let [s,c] of main(h,l))add(check,s,c);if(check.size)throw Error("main match")}
return {h,count}}
let out=[];for(let k=1;k<=2;k++)for(let t=4;t<=10;t++){let prev=null,fields=0,coeff=0,match=0;for(let r=0;r<=Math.floor((t-4)/2);r++){let L=t-1-2*r,C=construct(k,L,r===0,prev);fields++;match+=C.count;coeff+=C.h.reduce((a,x)=>a+[...x.values()].reduce((b,p)=>b+p.size,0),0);prev=C.h}out.push({k,t,fields,coeff,match})}console.log(JSON.stringify(out,null,2))