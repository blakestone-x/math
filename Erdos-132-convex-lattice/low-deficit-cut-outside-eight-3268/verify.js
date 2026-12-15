// Independent exact graph-only screen (3268), Node.js, no dependencies.
function row(R,occupied){
  const A=R,B=R+1,C=R+2,D=R+3;
  const ev=[],od=[];for(let v=0;v<R;v++)(v%2?od:ev).push(v);
  const cycle=[...ev,A,C,...od,B,D], N=cycle.length;
  const pos=new Map(cycle.map((v,i)=>[v,i]));
  const ends=[R%2===0?R-2:R-1,R%2===0?R-1:R-2];
  const terminals=[[...ends,A,B],[A,B,C,D],[C,D,1,0]];
  const targets=cycle.map(()=>new Set()),doubles=[];
  for(let i=1;i<R-1;i++){targets[i-1].add(i);targets[i+1].add(i);}
  terminals.forEach(([x,a,y,b],k)=>{
    for(const [l,r,u,v] of [[x,y,a,b],[a,b,x,y]]){
      if((pos.get(l)+1)%N!==pos.get(r))throw Error("nonconsecutive supports");
      targets[l].add(u);targets[l].add(v);targets[r].add(u);targets[r].add(v);
      if(k!==occupied)doubles.push([2*pos.get(l)+1,[l,r],new Set([u,v])]);
    }
  });
  let layouts=0,eight=0,max=0;
  function visit(singles){
    layouts++;
    const sites=doubles.concat(singles.map(v=>[2*pos.get(v),[v],targets[v]])).sort((a,b)=>a[0]-b[0]);
    const edges=[];
    for(let i=0;i<8;i++)for(let j=i+1;j<8;j++){
      if(sites[i][1].some(v=>sites[j][2].has(v))&&sites[j][1].some(v=>sites[i][2].has(v)))edges.push([i,j]);
    }
    const neighbor=edges.map(([a,b],i)=>edges.reduce((m,[c,d],j)=>{
      const share=a===c||a===d||b===c||b===d;
      const alternate=a<c&&c<b&&b<d||c<a&&a<d&&d<b;
      return i!==j&&(share||alternate)?m|(1<<j):m;
    },0));
    const count=x=>{let n=0;for(;x;x&=x-1)n++;return n;};
    const clique=(remaining,size)=>{
      if(size>best)best=size;
      while(size+count(remaining)>best){
        const bit=remaining&-remaining;remaining^=bit;
        clique(remaining&neighbor[31-Math.clz32(bit)],size+1);
      }
    };
    let best=0;clique((1<<edges.length)-1,0);
    if(best>=8)eight++; max=Math.max(max,best);
  }
  function counts(v,left,singles){
    if(left===0){visit(singles);return;}
    if(v===N)return;
    const lim=(v===0||v===R-1)?1:left;
    for(let k=0;k<=Math.min(left,lim);k++)counts(v+1,left-k,singles.concat(Array(k).fill(v)));
  }
  counts(0,4,[]);
  return {R,occupied,layouts,eight,max};
}
const rows=[];for(let R=8;R<=11;R++)for(let j=0;j<3;j++)rows.push(row(R,j));
if(rows.some((r,i)=>r.eight!==0||r.max!==7||r.layouts!==[1210,1639,2171,2821][Math.floor(i/3)]))throw Error(JSON.stringify(rows));
console.log(JSON.stringify(rows,null,2));
