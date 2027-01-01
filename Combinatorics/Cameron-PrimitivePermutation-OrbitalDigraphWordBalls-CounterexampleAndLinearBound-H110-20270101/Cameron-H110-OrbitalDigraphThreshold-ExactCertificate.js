function check(m,d) {
  const n=m+1,a=Array.from({length:n},(_,i)=>i===m?m:(i+1)%m),
    b=Array.from({length:n},(_,i)=>i===0?m:i===m?0:i),S=[a,b];
  const pairs=[n+d+1], seen=new Set(pairs); let prev=0;
  const strong=()=>{
    for(let direction=0;direction<2;direction++) {
      const R=new Set([0]); let change=true;
      while(change){change=false;for(const k of pairs) {
        let x=Math.floor(k/n), y=k%n;if(direction)[x,y]=[y,x];
        if(R.has(x)&&!R.has(y)){R.add(y);change=true;}
      }}
      if(R.size!==n)return false;
    }return true;
  };
  const step=()=>{const end=pairs.length;for(;prev<end;prev++) {
    const k=pairs[prev],u=Math.floor(k/n),v=k%n;
    for(const s of S){const k2=s[u]*n+s[v];if(!seen.has(k2)){seen.add(k2);pairs.push(k2);}}
  }};
  for(let l=0;l<m;l++)step();
  const C=i=>i===m||i%d===0;
  if(pairs.some(k=>C(Math.floor(k/n))&&!C(k%n)))throw Error('sink failed');
  if(strong())throw Error('radius m strong');
  step();
  if(!strong())throw Error('radius m+1 not strong');
}
let count=0;
for(let m=4;m<=40;m++)for(let d=2;d<m;d++)if(m%d===0){check(m,d);count++;}
console.log('PASS '+count+' exact threshold cases through m=40');
