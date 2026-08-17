#!/bin/bash

echo "ROUND ROBIN CPU SCHEDULING"

echo "Enter number of processes:"
read n

declare -a bt
declare -a rem_bt
declare -a wt
declare -a tat

echo "Enter Burst Time for each process:"

for ((i=0;i<n;i++))
do
    echo -n "Burst Time for P$((i+1)): "
    read bt[$i]

    rem_bt[$i]=${bt[$i]}
    wt[$i]=0
done

echo "Enter Time Quantum:"
read tq

time=0

while true
do
    done_flag=1

    for ((i=0;i<n;i++))
    do
        if [ ${rem_bt[$i]} -gt 0 ]
        then
            done_flag=0

            if [ ${rem_bt[$i]} -gt $tq ]
            then
                time=$((time+tq))
                rem_bt[$i]=$((rem_bt[$i]-tq))
            else
                time=$((time+rem_bt[$i]))

                wt[$i]=$((time-bt[$i]))

                rem_bt[$i]=0
            fi
        fi
    done

    [ $done_flag -eq 1 ] && break
done

echo
echo -e "Process\tBT\tWT\tTAT"

total_wt=0
total_tat=0

for ((i=0;i<n;i++))
do
    tat[$i]=$((bt[$i]+wt[$i]))

    total_wt=$((total_wt+wt[$i]))
    total_tat=$((total_tat+tat[$i]))

    echo -e "P$((i+1))\t${bt[$i]}\t${wt[$i]}\t${tat[$i]}"
done

avg_wt=$(awk "BEGIN {printf \"%.2f\", $total_wt/$n}")
avg_tat=$(awk "BEGIN {printf \"%.2f\", $total_tat/$n}")

echo
echo "Average Waiting Time = $avg_wt"
echo "Average Turnaround Time = $avg_tat"
