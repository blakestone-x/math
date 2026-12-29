function search(N,C){let E=Array.from({length:C+1},()=>[]),tri=0;for(let a=1;a<=N;a++)for(let b=a;b<=N;b++)for(let c=b;c<=N&&c<a+b;c++){let z=(a+b+c)*(-a+b+c)*(a-b+c)*(a+b-c);let r=Math.round(Math.sqrt(z));if(r*r!==z||r%4)continue;let area=r/4;tri++;for(let q=Math.max(1,Math.ceil(area/N));q<=C&&q<=area;q++)if(area%q===0)E[q].push([area/q,a,b,c]);}
for(let q=1;q<=C;q++){let alive=new Uint8Array(N+1).fill(1);alive[0]=0;let changed=true,rounds=0;while(changed){let next=new Uint8Array(N+1);for(let [t,a,b,c]of E[q])if(alive[t]&&alive[a]&&alive[b]&&alive[c])next[t]=1;changed=next.some((x,i)=>x!==alive[i]);alive=next;rounds++;}let S=[];for(let i=1;i<=N;i++)if(alive[i])S.push(i);if(S.length){let witness=S.map(t=>E[q].find(([u,a,b,c])=>u===t&&alive[a]&&alive[b]&&alive[c]));return {N,C,tri,q,S,witness,rounds}}}return {N,C,tri,none:true}}

console.log(search(500,1000));

