#!/bin/bash
curl -s https://api.restful-api.dev/objects/ff808181a09d98f701a155c3e0f02249 | python3 -c '
import json,sys;d=json.load(sys.stdin)["data"];m={x[0]:x for x in d["i"]};o=[i for i in d.get("o",[]) if i in m]+[i for i in m if i not in d.get("o",[])];dn=set(d.get("d",[]))
print(len(dn),"of",len(m),"packed");[print("-",m[i][1]) for i in o if i not in dn]'
