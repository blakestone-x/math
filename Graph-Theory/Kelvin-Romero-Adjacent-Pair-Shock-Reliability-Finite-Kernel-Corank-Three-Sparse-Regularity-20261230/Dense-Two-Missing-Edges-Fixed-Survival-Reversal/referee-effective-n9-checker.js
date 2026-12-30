'use strict';
console.log(JSON.stringify((()=>{
const bin=(n,k)=>{let a=1n;for(let i=1;i<=k;i++)a=a*BigInt(n-i+1)/BigInt(i);return a};
function add(M,k,v){M.set(k,(M.get(k)||0n)+v)}
function hist(n,missing){
 let f=Array(n).fill(0);for(let[u,v]of missing){f[u]++;f[v]++}
 let grouped=new Map();
 for(let mask=0;mask<1<<missing.length;mask++){
 const parent=Array.from({length:n},(_,i)=>i),ds=Array(n).fill(0);let e=0,ok=true;
 function root(x){while(parent[x]!==x)x=parent[x];return x}
 for(let i=0;i<missing.length;i++)if(mask>>i&1){let[u,v]=missing[i],a=root(u),b=root(v);if(a===b){ok=false;break}parent[a]=b;ds[u]++;ds[v]++;e++}
 if(!ok)continue;
 let comp=new Map();for(let i=0;i<n;i++){let k=root(i);if(!comp.has(k))comp.set(k,[]);comp.get(k).push(i)}
 const groups=[...comp.values()].filter(a=>a.length>1),shift=ds.map(x=>Math.max(0,x-1)),B=n-e-2;
 function visit(i){if(i===groups.length){let pairs=f.map((x,j)=>[x,shift[j]]).sort((x,y)=>x[0]-y[0]||x[1]-y[1]);let key=JSON.stringify([B,pairs]);add(grouped,key,e%2?-1n:1n);return}for(let x of groups[i]){shift[x]++;visit(i+1);shift[x]--}}
 visit(0);
 }
 let out=new Map();
 for(const [key,sign] of grouped){if(sign===0n)continue;let [B,pairs]=JSON.parse(key),dp=Array.from({length:B+1},()=>new Map());dp[0].set(0,1n);
 for(let[f,s]of pairs){let next=Array.from({length:B+1},()=>new Map());for(let used=0;used<=B;used++)for(let y=0;y<=B-used;y++){let b=bin(used+y,y),x=y+s,delta=x*(x-1)/2+f*x;for(const [h,c]of dp[used])add(next[used+y],h+delta,c*b)}dp=next}
 for(const [h,c]of dp[B])add(out,h,c*sign)
 }
 for(const c of out.values())if(c<0n)throw Error('negative coefficient');
 return out;
}
const pow=(x,k)=>x**BigInt(k);
const result=[];
for(let n=9;n<=18;n++){
 let L=n-2,K=L*(L-1)/2,M=[[0,1],[2,3]],A=[[0,1],[0,2]],types=[[[0,3],n-3],[[1,2],1],[[1,3],2*(n-3)],[[3,4],(n-3)*(n-4)/2]],f=[2,1,1],terms=new Map();
 let hm=hist(n,M),ha=hist(n,A),total=h=>[...h.values()].reduce((a,b)=>a+b,0n);
 for(let [h,c] of hm)add(terms,K-h,-c);
 for(let [h,c] of ha)add(terms,K-h,c);
 for(const [[u,v],mult]of types){let he=hist(n,A.concat([[u,v]])),d1=n-1-(f[u]||0),d2=n-1-(f[v]||0);for(let [h,c]of he)add(terms,K-h+d1+d2-4,-BigInt(mult)*c)}
 let min=Math.min(...terms.keys()),max=Math.max(...terms.keys()),num=0n;for(let[e,c]of terms)num+=c*pow(43n,e-min)*pow(100n,max-e);
 if(num<=0n)throw Error('inequality failed n='+n);
 let denom=pow(43n,Math.max(0,-min))*pow(100n,Math.max(0,max));let numer=num*pow(43n,Math.max(0,min))*pow(100n,Math.max(0,-max));let floor=Number(numer*100n/denom)/100;
 result.push({n,M:total(hm).toString(),A:total(ha).toString(),marginFloorHundred:floor,integerPositive:true});
}
return result;})(),null,2));