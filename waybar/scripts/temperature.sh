#!/usr/bin/env bash

if command -v sensors >/dev/null 2>&1; then
  temp=$(sensors 2>/dev/null | awk '/Package id 0|Tdie|Tctl|Core 0/{
     for(i=1;i<=NF;i++) if ($i ~ /\+[0-9]+\.[0-9]°C/){gsub(/[^0-9.]/,"",$i); print $i; exit}
  }')
fi

printf '{"text":"%s°C"}\n' "$temp"

