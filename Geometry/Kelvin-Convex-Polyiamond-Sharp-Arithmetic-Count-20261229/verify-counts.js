function checkLocal(){let tests=0,gs=0,max2=0;for(let p of [2,3,5,7,11,13,17,19,29]){for(let e=1,q=p;q<=600;e++,q*=p){let sq=Array(q).fill(0);for(let a=0;a<q;a++)sq[a*a%q]++;for(let k=0;k<q;k++){let R=0;for(let a=0;a<q;a++)R+=sq[a]*sq[(q-k-a+q)%q];if(p===2){if(R>4*q)throw Error('2 bound');max2=Math.max(max2,R/q)}else{let v=0,z=k;if(k===0)v=e;else while(z%p===0){z/=p;v++}let want;if(p%4===1)want=v>=e?q+e*(q-q/p):(v+1)*(q-q/p);else want=v>=e?(e%2?q/p:q):v%2?0:q+q/p;if(R!==want)throw Error('local '+[p,e,k,R,want])}tests++}}}
for(let p of [3,5,7,11,13,17,19])for(let v=0;v<20;v++){let chi=p%4===1?1n:-1n,pp=BigInt(p),pow=pp**BigInt(v+2),left=pow,right=0n;
for(let e=1;e<=v;e++)left+=chi**BigInt(e)*(pp-1n)*pp**BigInt(v+1-e);
left-=chi**BigInt(v+1);
for(let j=0;j<=v;j++)right+=(pp*pp-chi)*chi**BigInt(j)*pp**BigInt(v-j);
if(left!==right)throw Error('Euler');gs++}
return {tests,gs,max2}}
function checkGeometry(K=100){let all=Array.from({length:K+1},()=>new Set()),upper=Array(K+1).fill(0),lower=Array(K+1).fill(0),checked=0;
function canon(A){let r=[];for(let d of [A,A.slice().reverse()])for(let i=0;i<6;i++)r.push(d.slice(i).concat(d.slice(0,i)).join(','));return r.sort()[0]}
for(let s=1;s<=K;s++)for(let t=1;t<=K;t++){if(2*s*t-2*Math.min(s,t)**2>K)continue;for(let a=0;a<=Math.min(s,t);a++)for(let d=0;d<=Math.min(s,t);d++){let k=2*s*t-a*a-d*d;if(k<=0||k>K)continue;checked++;let u=s+t-a-d,w=Math.min(s,t,u);if(w*w>k)throw Error('geometry');all[k].add(canon([a,s-a,t-d,d,s-d,t-a]))}}
for(let k=1;k<=K;k++){let X=Math.floor(Math.sqrt(k)),Y=Math.floor(Math.sqrt(k/2));for(let s=1;s<=X;s++){let R=0;for(let a=0;a<s;a++)for(let d=0;d<s;d++)if((k+a*a+d*d)%s===0)R++;upper[k]+=4*R;if(s%2&&s>=Y/2&&s<=Y)lower[k]+=R;}if(all[k].size>upper[k]||24*all[k].size<lower[k])throw Error('count bound')}
return {K,checked,c:all.slice(1,31).map(x=>x.size),maxRatioUpper:Math.max(...all.slice(1).map((x,i)=>x.size/upper[i+1]))}}
console.log(JSON.stringify({local:checkLocal(),geometry:checkGeometry(120)}));

