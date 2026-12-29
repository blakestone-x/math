'use strict';let cases=0,distinct=0,starts=0,sparse=0,pairs=0;let rank=[];
function check(x){if(!x)throw Error("failed")}
function add(c,k){for(let j=1;j<=2*k-3;j+=2)c[j]++;c[k-1]++}
function comp(N,d,f){let a=Array(d).fill(0);function rec(i,s){if(i===d-1){a[i]=s;f(a);return}for(let j=0;j<=s;j++){a[i]=j;rec(i+1,s-j)}}rec(0,N)}
function C(n,k){if(k<0||n<k)return 0;let x=1;for(let j=1;j<=k;j++)x=x*(n-j+1)/j;return Math.round(x)}
function key(c){let a=c.slice(1);while(a.length&&a.at(-1)===0)a.pop();return a.join(",")}
for(let n=4;n<=16;n++){let M=new Map(),S=new Set(),B=new Set(),D=new Set(),startSum=0;
for(let k=4;k<=n;k++)for(let h=k-1;h<n;h++){
let len=Math.max(h,2*k-3)+1,base=Array(len).fill(0);add(base,k);for(let j=k;j<=h;j++)base[j]++;
let num=0;comp(n-h-1,h+1,a=>{let c=base.slice();a.forEach((x,i)=>c[i]+=x);let id=key(c);num++;cases++;if(!M.has(id))M.set(id,new Set());M.get(id).add(k);if(h<=2*k-5)S.add(id);else if(h===2*k-4)B.add(id);else D.add(id)});check(num===C(n-1,h))
}
for(let id of S)check(M.get(id).size===1&&!B.has(id)&&!D.has(id));
for(let id of D){let c=[0,...id.split(",").map(Number)];let h=c.length-1;c[0]=n-c.reduce((a,b)=>a+b,0);let ks=[];for(let k=4;k<=Math.floor((h+3)/2);k++){let b=Array(h+1).fill(0);add(b,k);for(let j=k;j<=h;j++)b[j]++;if(b.every((x,j)=>x<=c[j]))ks.push(k)}let s=ks.filter(k=>!ks.includes(k-1));check(s.length>=1);startSum+=s.length;for(let i=0;i<s.length;i++)for(let j=i+1;j<s.length;j++)check(s[j]>=2*s[i]+1)}
let expected=0;for(let h=5;h<n;h++)expected+=C(n-1,h)+(Math.floor((h+3)/2)-4)*C(n-2,h-1);check(startSum===expected);sparse+=S.size;starts+=startSum;distinct+=M.size;rank.push([n,M.size,S.size,D.size,startSum])
}
for(let h=15;h<=100;h++)for(let k=4;k<=(h+3)/2;k++)for(let j=2*k+1;j<=(h+3)/2;j+=2){let a=Array(h+1).fill(0),b=a.slice();add(a,k);add(b,j);for(let i=k;i<=h;i++)a[i]++;for(let i=j;i<=h;i++)b[i]++;let c=a.map((x,i)=>Math.max(x,b[i]));let d=c.reduce((x,y)=>x+y,0)-(h+1);check(d>=Math.floor((j-k)/2));check(c[j-2]===1&&c[j-2]===b[j-2]);if(k>4)check(c[k-2]===a[k-2]);pairs++}
console.log({cases,distinct,starts,sparse,pairs,rank});
