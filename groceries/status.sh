#!/bin/bash
# Prints Groceries (19 Dec 2026) progress and remaining items in saved order
curl -s "https://api.restful-api.dev/objects/ff808181a2289a8e01a28eec18b80f60" | python3 -c '
import json,sys;d=json.load(sys.stdin)["data"];m={x[0]:x for x in d["i"]};o=[i for i in d.get("o",[]) if i in m]+[i for i in m if i not in d.get("o",[])];dn=set(d.get("d",[]))
print(len([i for i in o if i in dn]),"of",len(m),"done");[print("-",m[i][1]) for i in o if i not in dn]'
