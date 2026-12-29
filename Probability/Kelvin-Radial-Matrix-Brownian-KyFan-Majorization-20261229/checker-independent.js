"use strict";
function gcd(a,b){while(b){[a,b]=[b,a%b]}return a<0n?-a:a}
function F(a,b=1n){let g=gcd(a,b);return [a/g,b/g]}
function add(x,y){return F(x[0]*y[1]+y[0]*x[1],x[1]*y[1])}
function sub(x,y){return add(x,[-y[0],y[1]])}
function d(w,i,j,a){let x=w[i],y=w[j]; if(i===j){let s=F(-a,2n*x*x);for(let h=0;h<w.length;h++)if(h!==i)s=add(s,F(-(x*x+w[h]*w[h]),(x*x-w[h]*w[h])**2n));return s;}return F(2n*x*y,(x*x-y*y)**2n)}
function D(w,i,j){let x=w[i],y=w[j];if(i!==j)return F(1n,(x-y)**2n);let s=F(0n);for(let h=0;h<w.length;h++)if(h!==i)s=add(s,F(-1n,(x-w[h])**2n));return s}
let rows=0,W=0,Y=0,Z=0;
function test(w){rows++;for(let k=1;k<=w.length;k++)for(let j=0;j<w.length;j++){if(j===k-1)continue;for(let a of [1n,2n,5n]){let v=F(0n);for(let i=0;i<k;i++){v=add(v,d(w,i,j,a));if(j+1<w.length)v=sub(v,d(w,i,j+1,a));}if(v[0]<=0n)throw Error("wish");W++;}
 let v=F(0n);for(let i=0;i<k;i++){v=add(v,D(w,i,j));if(j+1<w.length)v=sub(v,D(w,i,j+1));}
 if(k===w.length){if(v[0]!==0n)throw Error("trace");Z++;}else {if(v[0]<=0n)throw Error("dyson");Y++;}
}}
function rec(w,hi,p){if(w.length===p){test(w);return;}for(let i=hi;i>=p-w.length;i--)rec([...w,BigInt(i)],i-1,p);}
for(let p=2;p<=6;p++)rec([],10,p);console.log({rows,W,Y,Z});
