   #!/bin/bash
   while read -r ip name rest; do
     [[ -z "$ip" || "$ip" == \#* ]] && continue
     if [[ "$ip" =~ ^[0-9]{1,3}(\.[0-9]{1,3}){3}$ ]]; then
       echo "OK: $ip $name"
     else
       echo "INVALID: $ip $name"
     fi
   done < /etc/hosts
