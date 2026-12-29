const xor=(a,b)=>a^b;
const sp=new Uint16Array(65536),rk=new Uint8Array(65536),par=new Uint8Array(16),ann=new Uint8Array(65536);
for(let i=1;i<16;i++)par[i]=par[i>>1]^(i&1);
sp[0]=1;for(let mask=1;mask<65536;mask++){let bit=mask&-mask,v=31-Math.clz32(bit),s=sp[mask-bit],u=s;for(let j=0;j<16;j++)if(s>>j&1)u|=1<<(j^v);sp[mask]=u;rk[mask]=rk[mask-bit]+(u!==s);}
for(let m=0;m<65536;m++)if(rk[m]===3){for(let h=1;h<16;h++){let ok=true;for(let i=1;i<16;i++)if(m>>i&1&&par[h&i]){ok=false;break}if(ok){ann[m]=h;break}}}
const perms=a=>a.length===0?[[]]:a.flatMap((v,i)=>perms(a.filter((_,j)=>j!==i)).map(p=>[v,...p]));
const bases=[];for(let m=0;m<65536;m++){if((m&1)||rk[m]!==4)continue;const a=[];for(let i=1;i<16;i++)if(m>>i&1)a.push(i);if(a.length===4)bases.push({m,a,p:perms(a)});}
const I=(1<<1)|(1<<2)|(1<<4)|(1<<8);
const trans=(m,t)=>{let out=0;for(let i=0;i<16;i++)if(m>>i&1)out|=1<<t[i];return out};
const orbits=new Set, reps=[];for(const B of bases)if(!orbits.has(B.m)){reps.push(B);for(const p of perms([1,2,4,8])){const t=Array.from({length:16},(_,i)=>p.reduce((s,x,j)=>s^(i>>j&1?x:0),0));orbits.add(trans(B.m,t));}}
const valid=new Uint8Array(65536);for(let m=0;m<65536;m++){let rem=15;while(rem){let found=0;for(let v=1;v<16;v++)if(m>>v&1){let u=v&rem;if(u&&!(u&(u-1))){found=u;break}}if(!found)break;rem^=found;}valid[m]=!rem;}
let robustCalls=0,actual=0,tests=0,cacheHits=0,winPairs=0;const cache=new Map;
function canonical(C,H,J,E){const pp=[...C].sort((a,b)=>a-b);const t=new Uint8Array(16);let span=[0],b=1;for(const m of [H,J,...pp])for(let i=1;i<16;i++)if((m>>i&1)&&!span.includes(i)){const len=span.length;for(let j=0;j<len;j++){t[span[j]^i]=t[span[j]]^b;span.push(span[j]^i)}b*=2;if(b===16)break;}return [...pp.map(x=>trans(x,t)).sort((a,b)=>a-b),trans(H,t),trans(J,t),trans(E,t)].join(',')}
function robust(C,H,J,E){const key=canonical(C,H,J,E);if(cache.has(key)){cacheHits++;return cache.get(key)}robustCalls++;const h3=ann[H],N=C.map(c=>Uint8Array.from({length:16},(_,v)=>ann[c|1<<v]));let good=true;
for(const B of bases){tests++;let ok=false;const W=E|B.m;for(const p of B.p){actual++;if(J>>p[3]&1)continue;let a=N[0][p[0]],b=N[1][p[1]],c=N[2][p[2]];if(!a||!b||!c)continue;let m=0;for(let v=1;v<16;v++)if(W>>v&1)m|=1<<(par[a&v]|par[b&v]<<1|par[c&v]<<2|par[h3&v]<<3);if(valid[m]){ok=true;break}}if(!ok){good=false;break}}
cache.set(key,good);return good;}
function tryP(B1,p){const U=sp[(1<<2)|(1<<p[1])];if(rk[U]!==2)return false;for(const B2 of bases){let ok=false;for(const q of B2.p){const C=[sp[1<<p[0]|1<<q[0]],sp[1<<1|1<<q[1]],U],H=sp[1<<4|1<<p[2]|1<<q[2]],J=sp[1<<8|1<<p[3]|1<<q[3]];if(C.some(x=>rk[x]!==2)||rk[H]!==3||rk[J]!==3)continue;if(robust(C,H,J,I|B1.m|B2.m)){ok=true;break}}if(!ok)return false;winPairs++;}return true;}
const out=[];for(let i=0;i<reps.length;i++){const B=reps[i];let found=null;for(const p of B.p)if(tryP(B,p)){found=p;break;}if(!found)throw Error("NO "+B.m);out.push([B.m,found]);if(i%10===9)console.error(JSON.stringify({i,robustCalls,actual,tests,cacheHits,winPairs}));}
console.log(JSON.stringify({bases:bases.length,orbits:reps.length,robustCalls,actual,tests,cacheHits,winPairs,out}))
