'use strict';
const assert=require('node:assert/strict'); let words=0,pairs=0,steps=0;
function types(w,before=new Set()){const T=new Map();for(let mask=0;mask<(1<<w.length);mask++){const s=w.filter((_,i)=>mask>>i&1),key=s.map(v=>1+s.filter(u=>u<v).length).join('');if(!T.has(key))T.set(key,new Set());T.get(key).add(s.filter(v=>before.has(v)).length);}return T;}
const excess=T=>[...T.values()].reduce((z,A)=>z+A.size-1,0);
function check(w){words++;const T=Array.from({length:w.length+1},(_,g)=>types(w,new Set(w.slice(0,g)))),d=T[0].size,E=Math.max(...T.map(excess));for(let g=1;g<w.length;g++){pairs++;const lo=Math.min(w[g-1],w[g]),hi=Math.max(w[g-1],w[g]);let v=w.slice(),cur=d,A=1;for(let z=lo;z<=hi;z++){const next=types(v.filter(u=>u!==z)).size;assert(cur<=(z+1)*next+z*E);v=v.filter(u=>u!==z);A*=z+1;cur=next;steps++;}assert(cur<=excess(T[g]));assert(d<=A*cur+(A-1)*E);assert(d<=(2*A-1)*E);}}
function perms(w,i=0){if(i===w.length)return check(w);for(let j=i;j<w.length;j++){[w[i],w[j]]=[w[j],w[i]];perms(w,i+1);[w[i],w[j]]=[w[j],w[i]];}}
for(let n=2;n<=7;n++)perms(Array.from({length:n},(_,i)=>i+1));assert.equal(words,5912);assert.equal(pairs,34406);assert.equal(steps,124544);console.log({words,pairs,steps});
