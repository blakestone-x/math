"use strict";
let stats={total:0,depth:{},eligible:0,eq:0,profile:0,general:0};
function C(n,k){let a=1;for(let i=1;i<=k;i++)a=a*(n-i+1)/i;return Math.round(a);}
for(let m=2;m<=7;m++)for(let Q=3;Q<=6;Q++){let k=Array(m).fill(0);
function rec(i){if(i<m){for(let t=1;t<=Q;t++){k[i]=t;rec(i+1)}return;}
for(let a=1;a<m;a++)for(let b=1;b<m;b++){let s=a+b;if(s%m&&k[a]+k[b]+(s>=m?1:0)<k[s%m])return;}
let A=k.map((x,i)=>x*m+i),c=Math.max(...A)-m+1,q=Math.ceil(c/m);if(q!==Q)return;
let L=0;for(let x=0;x<c;x++)if(x>=A[x%m])L++;
let prim=[m];for(let a=1;a<m;a++){let X=A[a],is=true;for(let b=1;b<m;b++){let z=(a-b+m)%m;if(z&&A[b]+A[z]===X){is=false;break;}}if(is)prim.push(X);}
let e=prim.filter(x=>x<c).length,et=prim.length,d=e-1;
let val=e*L-q*(m-et+e);stats.total++;stats.depth[q]=(stats.depth[q]??0)+1;
if(d>0){let lower=e*d-q*C(d+1,2);for(let h=3;h<=q;h++){let N=C(d+h-1,h),num=e*(C(d+h-1,h-1)-1)-q*N;lower+=Math.min(0,num);}if(val<lower)throw Error("general");}else if(val!==0)throw Error("one");stats.general++;
if(q<=4||e>=q){stats.eligible++;let bound=e-C(e+q-2,q-1);if(val<bound)throw Error(JSON.stringify({m,k,q,e,val,bound}));if(val===bound){stats.eq++;if(e>=q||(q===3&&e>=2)||(q===4&&e>=3)){let G=prim.filter(x=>x!==m&&x<c);if(G.some(x=>Math.ceil((c-x)/m)!==q-2))throw Error("depth");
let seen=new Set([0]);let layers=[[]];function sums(start,j,x,arr){if(j===0){arr.push(x);return;}for(let i=start;i<G.length;i++)sums(i,j-1,x+G[i],arr);}for(let j=1;j<q;j++){let arr=[];sums(0,j,0,arr);for(let x of arr){let r=x%m;if(seen.has(r)||A[r]!==x||Math.max(0,Math.ceil((c-x)/m))!==q-1-j)throw Error("profile");seen.add(r);}layers.push(arr);}
let decomposable=A.filter(x=>x&&!prim.includes(x));if(decomposable.length!==seen.size-d-1)throw Error("decomp");stats.profile++;}}}}
rec(1);}
console.log(JSON.stringify(stats));
