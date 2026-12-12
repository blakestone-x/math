'use strict';
const ok=(v,s)=>{if(!v)throw Error(s)};
function prime(n){if(n<2)return false;for(let i=2;i*i<=n;i++)if(n%i===0)return false;return true}
function pw(b,e,l){let v=1;for(;e;e=Math.floor(e/2),b=b*b%l)if(e%2)v=v*b%l;return v}
let sets=0,windows=0,primes=0,strips=0,rows=0,extra=0,ex=null;
for(let a=3;a<=71;a+=2)for(const P of [73,79,83,89]){sets++;const used=new Set();
for(let v=1;v<a;v+=2)if((a-1)%v===0){windows++;const b=(a-1)/v;
 for(let l=b*P+1;v*l<a*P;l++)if(prime(l)){ok(!used.has(l),'duplicate window prime');used.add(l);primes++;if(v>1)extra++;
 const n=a*P-1,d=n-v*l;ok(Math.floor(n/l)===v&&0<=d&&d<l&&d%2===1,'Lucas strip support');
 let terms=[1];for(let k=1;k<=d;k++)terms.push(terms.at(-1)*(d-k+1)%l*pw(k,l-2,l)%l);
 for(let i=0;i<=v;i++){strips++;const s=i*l-i*b*P;ok(s>=0&&s+d<P,'single block');for(let m=2;m<=7;m++){let z=0;for(let k=0;k<=d;k++)z+=(k%2?-1:1)*pw(terms[k],m,l);ok(z%l===0,'alternating strip');rows++}}
 if(v>=9&&!ex)ex=[a,P,v,l,d];
 }}}
console.log('multiplier/widths, aligned windows, disjoint primes, primes beyond v=1:',sets,windows,primes,extra);
console.log('contained Lucas strips, alternating-power checks:',strips,rows);
console.log('first v>=9 example (a,P,v,prime,d):',ex.join(', '));