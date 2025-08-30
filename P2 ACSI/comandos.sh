top -b -n 1080 -d 5 | grep -i -e "%Cpu(s)" -e "top -" | awk '/^top -/ {hora=$3} /%Cpu/ {print hora";", 100-$8";", $2";", $4";"}' > finalResultCPU.csv

vmstat -n 3 3600 | while read line; do echo "$(date '+%H:%M:%S') $line"; done | awk '{if (NR>2) print $1";", $5";", 2039040 - $5";", ((2039040-$5)/2039040)*100";"}' > finalResultMemoria.csv

# No hacemos 100-cpu porque lo hacemos en el excel ya que sale erróneo si no
top -b -n 1200 -d 6 | grep -i -e "%Cpu(s)" -e "top -" -e "KiB Mem" | awk '/^top -/ {hora=$3} /%Cpu/ {cpu=$8} /KiB Mem/ {print hora";", cpu";",  $4-$6"; ", (($4-$6)/$4)*100"; "}' > finalResultParalelo.csv

