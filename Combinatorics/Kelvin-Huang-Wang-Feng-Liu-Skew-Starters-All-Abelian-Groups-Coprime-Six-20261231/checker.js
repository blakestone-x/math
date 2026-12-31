// Direct exact certificate for C5 x C25, encode (i,j) as i+5*j.
const pairs=[[1,105],[2,79],[5,76],[6,45],[3,14],[25,99],[22,55],[16,96],[15,117],[19,41],[21,62],[51,110],[69,113],[4,86],[42,56],[73,98],[75,89],[93,120],[77,106],[63,121],[59,61],[107,115],[8,34],[50,123],[67,84],[71,83],[92,97],[35,68],[101,109],[18,82],[7,9],[24,81],[20,102],[27,40],[32,38],[37,90],[29,49],[60,70],[44,48],[47,66],[26,100],[17,57],[46,95],[33,112],[11,58],[23,78],[28,116],[74,91],[64,94],[53,103],[12,43],[13,31],[65,80],[36,72],[54,114],[39,122],[30,108],[52,87],[85,124],[10,111],[88,104],[118,119]];
const mod=(x,m)=>(x%m+m)%m;
const add=(a,b,sign=1)=>mod(a%5+sign*(b%5),5)+5*mod(Math.floor(a/5)+sign*Math.floor(b/5),25);
const lists=[[],[],[]];
for(const [x,y] of pairs){lists[0].push(x,y);const d=add(x,y,-1),s=add(x,y);lists[1].push(d,add(0,d,-1));lists[2].push(s,add(0,s,-1));}
for(const l of lists){l.sort((a,b)=>a-b);if(l.length!==124||l.some((x,i)=>x!==i+1))throw Error("not exact cover");}
console.log(JSON.stringify({pairs:pairs.length,endpointChecks:lists[0].length,differenceChecks:lists[1].length,sumChecks:lists[2].length}));