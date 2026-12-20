# yongurt @ 12/12/26
# total cpu usage
echo -n "CPU Usage: "
top -ibn1 | grep "Cpu(s)" | sed "s/.*, *\([0-9.]*\)%* id.*/\1/" | awk '{print 100 - $1"%"}'
echo
# total mem usage ( free vs used %)
echo "RAM Usage: "
free -h | awk '/^Mem:/ {print " Total: "$2, "  Used: "$3, "  Free: "$4}'
echo
# total disk usage ( free vs used %)
echo "Disk Usage: "
df --sync -h --total --output="size,used,avail" | sed -n '1p;$p'
echo
# top 5 processes by cpu usage
echo "Top 5 CPU Usage: "
top -bn1 -o %CPU | sed -n '7,12p'
echo
# top 5 processes by mem usage
echo "Top 5 RAM Usage: "
top -bn1 -o %MEM | sed -n '7,12p'
echo
