'use strict';
const eq=(a,b)=>JSON.stringify(a)===JSON.stringify(b);
const g=a=>a===3?1:a===11?3:Math.ceil(5*(a+1)/19);
const G0=a=>Math.ceil(4*(a+1)/15);
const G=a=>a===3?1:a===11?3:G0(a);
const low=[];
for(let a=3;a<=23;a++)if(G(a)>g(a))low.push([a,g(a),G(a)]);
if(!eq(low,[[18,5,6]]))throw Error(low);
const costs=[0,1,1,2,2,3],minTop=[0,4,5,6,6,8],minProper=[0,4,5,6,7,9];
const cases=[];
for(let b=1;b<=5;b++){
 const f=costs[b];
 if(3*minProper[b]+4*b<15*f)throw Error(['proper',b]);
 let n=minTop[b];
 while(3*n+4*b-4<15*f){cases.push([n,b,3*n-b]);n++;}
}
if(!eq(cases,[[4,1,11],[6,3,15],[7,3,18],[8,5,19],[9,5,22]]))throw Error(cases);
console.log('small',JSON.stringify(low),'final-block-exceptions',JSON.stringify(cases));
for(const [loss,budget] of [[3,1],[11,3],[10,3]])for(let i=0;i<15;i++)
 if(G0(30+i+loss)-G0(30+i)>budget)throw Error(['ceiling',loss,budget,i]);
const weights=[3*4+4*2,4*4-15,4*12-3*15];
if(!eq(weights,[20,1,3]))throw Error(weights);
console.log('ring-charge,singleton-deficit,square-deficit',weights.join(','));
function band(r,w,c){
 let R=0;while(w*(R+1+Math.floor((R+1)/3))<r+c)R++;return R;
}
for(const r of [42,90,92,100,200,1000]){
 const oldZero=Math.floor((r+55)/5),zero=Math.floor((r+43)/4);
 console.log('rank',r,'old/new-zero',oldZero,zero,'old/new-decorated',band(r,5,56),band(r,4,44));
}
