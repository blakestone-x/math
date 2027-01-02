// Exact comparison-matrix and ordered-partition diagnostic.
function S(n,k){if(!n)return +(k===0);if(!k||k>n)return 0;return k*S(n-1,k)+S(n-1,k-1)}
function fac(n){let v=1;while(n>1)v*=n--;return v}
let matrices=0,pairs=0;
for(let d=1;d<=4;d++){
 let found=0;
 for(let mask=0;mask<2**(d*d);mask++){let R=[];for(let i=0;i<d;i++)R.push((mask>>(i*d))&((1<<d)-1));
 let ok=true;for(let i=0;i<d;i++)for(let j=i+1;j<d;j++)if((R[i]&R[j])!==R[i]&&(R[i]&R[j])!==R[j])ok=false;
 if(ok)found++}
 let expected=0;for(let k=0;k<=d;k++)expected+=(fac(k)*S(d+1,k+1))**2;
 if(found!==expected)throw Error("lonesum count mismatch");matrices+=2**(d*d);console.log("d",d,"exact pattern count",found)
}
function list(d,k){let out=[];for(let u=0;u<k**d;u++){let q=u,A=[];for(let i=0;i<d;i++){A.push(q%k);q=Math.floor(q/k)}if(new Set(A).size===k)out.push(A)}return out}
for(let d=1;d<=5;d++)for(let k=1;k<=d;k++){
 let L=list(d,k);if(L.length!==fac(k)*S(d,k))throw Error("surjection count");
 for(let a of L)for(let b of L)for(let before of [false,true]){
 let rs=Array(d).fill(0),cs=Array(d).fill(0);
 for(let i=0;i<d;i++)for(let j=0;j<d;j++){let cmp=(a[i]<b[j]||a[i]===b[j]&&before)?1:0;rs[i]+=cmp;cs[j]+=cmp}
 let R=[...new Set(rs)].sort((x,y)=>y-x),C=[...new Set(cs)].sort((x,y)=>x-y);
 if(a.some((x,i)=>R.indexOf(rs[i])!==x)||b.some((x,i)=>C.indexOf(cs[i])!==x))throw Error("pair recovery mismatch");pairs++
 }
}
console.log("PASS exact matrix masks",matrices,"ordered code pairs/both index orders",pairs);
