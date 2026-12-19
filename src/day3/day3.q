\cd ../day3
\pwd

map:(".#"!01b) read0 `$"input.txt";

// check each rows extract ordered pairs
hits:{o:where x;c:o cross o; c where { x[1]>x[0]} each c } each map;
 
// for each pair check if other 2 vertices exist 
sum count each {[hit;y] d:last deltas flip hit;x: first flip hit;x; r:flip {[x;y;d] (y,x,d, map[y+d;x] and map[y+d;x+d])}'[x;count[x]#y;d];r where r[3] }'[hits;til count hits]

