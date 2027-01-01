// Exact finite diagnostic: all ordered pairs in F3 semidirect C2.
const G=Array.from({length:6},(_,i)=>[i%3,Math.floor(i/3)]);
const id=([x,y])=>x+3*y;
const mul=([x,y],[u,v])=>[(x+(y?-u:u)+3)%3,(y+v)%2];
const out={};
for(const a of G)for(const b of G){
 let x=a,y=b,n=0,S=new Set();
 do{S.add(id(x)); [x,y]=[y,mul(x,y)];n++;if(n>36)throw Error('not periodic');}
 while(id(x)!==id(a)||id(y)!==id(b));
 const k=[n,S.size,S.has(0)].join('/');
 out[k]=(out[k]||0)+1;
}
const expected={'1/1/true':1,'8/3/true':8,'3/2/true':9,'6/5/false':18};
for(const k of Object.keys(expected))if(out[k]!==expected[k])throw Error(k);
if(Object.keys(out).length!==4)throw Error('unexpected orbit');
for(const k of Object.keys(expected))console.log(k+': '+out[k]);
console.log('PASS all 36 ordered pairs');
