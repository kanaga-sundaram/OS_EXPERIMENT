# Operating Systems Lab - Programs and Sample Outputs

GitHub-ready transcription based on the uploaded OS lab PDF (pages 7-20).

> **Important:** The PDF starts midway through Experiment 4, so Experiment 4 is included only as a partial shell-script fragment. Experiment 5 onward is complete in the uploaded pages.

> **Corrections:** The PDF versions of LRU and Optimal Page Replacement contain issues. Their exact PDF versions are preserved, and separate corrected versions are provided. SCAN and C-SCAN are concept-demonstration programs in the PDF rather than full seek-calculation implementations.

## Compile / run

```bash
# C program
gcc program.c -o program
./program

# pthread program
gcc thread.c -o thread -pthread
./thread

# shell script
chmod +x program.sh
./program.sh
```


# Beyond Syllabus 01 VM Performance


## `vm_performance.c`

> **Note:** The numeric output depends on the Linux machine/VM where the program is executed.

```c
#include <stdio.h>
#include <stdlib.h>
int main()
{
    printf("=== VIRTUAL MACHINE PERFORMANCE ANALYZER ===\n\n");
    printf("CPU INFORMATION:\n");
    system("top -bn1 | grep 'Cpu'");
    printf("\nMEMORY INFORMATION:\n");
    system("free -h");
    printf("\nDISK INFORMATION:\n");
    system("df -h");
    return 0;
}
```

### Sample output

```text
=== VIRTUAL MACHINE PERFORMANCE ANALYZER ===

CPU INFORMATION:
<CPU usage returned by top>

MEMORY INFORMATION:
<system memory table returned by free -h>

DISK INFORMATION:
<filesystem usage table returned by df -h>
```


# Beyond Syllabus 02 CPU Scheduling


## `cpu_fcfs.c`

```c
#include <stdio.h>
int main()
{
    int n, i;
    int bt[20], wt[20], tat[20];
    float avg_wt = 0, avg_tat = 0;
    printf("Enter Number of Processes: ");
    scanf("%d", &n);
    for(i = 0; i < n; i++)
    {
        printf("Enter Burst Time for P%d: ", i + 1);
        scanf("%d", &bt[i]);
    }
    wt[0] = 0;
    for(i = 1; i < n; i++) wt[i] = wt[i - 1] + bt[i - 1];
    for(i = 0; i < n; i++)
    {
        tat[i] = wt[i] + bt[i];
        avg_wt += wt[i];
        avg_tat += tat[i];
    }
    printf("\nProcess\tBT\tWT\tTAT\n");
    for(i = 0; i < n; i++)
        printf("P%d\t%d\t%d\t%d\n", i + 1, bt[i], wt[i], tat[i]);
    printf("\nAverage Waiting Time = %.2f", avg_wt / n);
    printf("\nAverage Turnaround Time = %.2f\n", avg_tat / n);
    return 0;
}
```

### Sample output

```text
Sample input:
4
5
3
8
6

Sample output:
Process BT WT TAT
P1      5  0  5
P2      3  5  8
P3      8  8  16
P4      6  16 22

Average Waiting Time = 7.25
Average Turnaround Time = 12.75
```


# Beyond Syllabus 03 Memory Visualizer


## `memory_visualizer.c`

```c
#include <stdio.h>
int main()
{
    int block[20], process[20];
    int allocation[20];
    int nb, np, i, j;
    printf("Enter number of memory blocks: ");
    scanf("%d",&nb);
    for(i=0;i<nb;i++)
    {
        printf("Block %d Size: ",i+1);
        scanf("%d",&block[i]);
    }
    printf("Enter number of processes: ");
    scanf("%d",&np);
    for(i=0;i<np;i++)
    {
        printf("Process %d Size: ",i+1);
        scanf("%d",&process[i]);
    }
    for(i=0;i<np;i++) allocation[i]=-1;
    for(i=0;i<np;i++)
    {
        for(j=0;j<nb;j++)
        {
            if(block[j]>=process[i])
            {
                allocation[i]=j;
                block[j]-=process[i];
                break;
            }
        }
    }
    printf("\nProcess\tSize\tBlock\n");
    for(i=0;i<np;i++)
    {
        printf("%d\t%d\t",i+1,process[i]);
        if(allocation[i]!=-1) printf("%d\n",allocation[i]+1);
        else printf("Not Allocated\n");
    }
    return 0;
}
```

### Sample output

```text
Sample input:
5
100
500
200
300
600
4
212
417
112
426

Sample output:
Process Size Block
1       212  2
2       417  5
3       112  2
4       426  Not Allocated
```


# Beyond Syllabus 04 Disk Simulator


## `disk_fcfs.c`

```c
#include <stdio.h>
#include <stdlib.h>
int main()
{
    int n, i;
    int req[20];
    int head;
    int totalSeek = 0;
    printf("Enter Number of Disk Requests: ");
    scanf("%d", &n);
    printf("Enter Disk Requests:\n");
    for(i = 0; i < n; i++) scanf("%d", &req[i]);
    printf("Enter Initial Head Position: ");
    scanf("%d", &head);
    printf("\nHead Movement Sequence:\n");
    printf("%d", head);
    for(i = 0; i < n; i++)
    {
        totalSeek += abs(req[i] - head);
        head = req[i];
        printf(" -> %d", head);
    }
    printf("\n\nTotal Head Movement = %d Cylinders\n", totalSeek);
    return 0;
}
```

### Sample output

```text
Sample input:
8
98 183 37 122 14 124 65 67
53

Sample output:
Head Movement Sequence:
53 -> 98 -> 183 -> 37 -> 122 -> 14 -> 124 -> 65 -> 67

Total Head Movement = 640 Cylinders
```


# Beyond Syllabus 05 Virtualization


## `virtualization_analyzer.c`

> **Note:** The exact output depends on the Linux/VM environment.

```c
#include <stdio.h>
#include <stdlib.h>
int main()
{
    printf("=== SYSTEM VIRTUALIZATION ANALYZER ===\n\n");
    printf("CPU INFORMATION:\n");
    system("lscpu");
    printf("\nMEMORY INFORMATION:\n");
    system("free -h");
    printf("\nKERNEL INFORMATION:\n");
    system("uname -a");
    return 0;
}
```

### Sample output

```text
=== SYSTEM VIRTUALIZATION ANALYZER ===

CPU INFORMATION:
<CPU/virtualization information returned by lscpu>

MEMORY INFORMATION:
<system memory table returned by free -h>

KERNEL INFORMATION:
<kernel information returned by uname -a>
```


# Experiment 04 Round Robin PARTIAL


## `round_robin_partial.sh`

> **Note:** The uploaded PDF starts in the middle of Experiment 4, so the declarations/input portion is not present. This file intentionally contains only the visible portion.

```bash
time=0
while true
do
    done=1
    for ((i=0;i<n;i++))
    do
        if [ ${rem_bt[i]} -gt 0 ]
        then
            done=0
            if [ ${rem_bt[i]} -gt $tq ]
            then
                time=$((time+tq))
                rem_bt[$i]=$((rem_bt[i]-tq))
            else
                time=$((time+rem_bt[i]))
                wt[$i]=$((time-bt[i]))
                rem_bt[$i]=0
            fi
        fi
    done
    [ $done -eq 1 ] && break
done

echo
echo -e "Process\tBT\tWT\tTAT"
total_wt=0
total_tat=0
for ((i=0;i<n;i++))
do
    tat[$i]=$((bt[i]+wt[i]))
    total_wt=$((total_wt+wt[i]))
    total_tat=$((total_tat+tat[i]))
    echo -e "P$((i+1))\t${bt[i]}\t${wt[i]}\t${tat[i]}"
done
avg_wt=$(awk "BEGIN {printf \"%.2f\", $total_wt/$n}")
avg_tat=$(awk "BEGIN {printf \"%.2f\", $total_tat/$n}")
echo
echo "Average Waiting Time = $avg_wt"
echo "Average Turnaround Time = $avg_tat"
```


# Experiment 05 IPC


## `ipc_pipe.c`

```c
#include<stdio.h>
#include<stdlib.h>
#include<unistd.h>
#include<string.h>
#include<sys/wait.h>

int main()
{
    int fd[2];
    pid_t pid;
    char message[] = "Hello from Child Process";
    char buffer[100];

    pipe(fd);
    pid = fork();

    if(pid == 0)
    {
        close(fd[0]);
        write(fd[1], message, strlen(message)+1);
        close(fd[1]);
        exit(0);
    }
    else
    {
        wait(NULL);
        close(fd[1]);
        read(fd[0], buffer, sizeof(buffer));
        printf("Message received from child: %s\n", buffer);
        close(fd[0]);
    }
    return 0;
}
```

### Sample output

```text
Message received from child: Hello from Child Process
```


## `ipc_pipe.sh`

```bash
#!/bin/bash
echo "Hello from Child Process" | cat
```

### Sample output

```text
Hello from Child Process
```


## `ipc_pipe_alternative.sh`

```bash
#!/bin/bash
(
    echo "Message from Child Process"
) | while read msg
do
    echo "Parent Received: $msg"
done
```

### Sample output

```text
Parent Received: Message from Child Process
```


# Experiment 06 Semaphore


## `semaphore.c`

> **Note:** Parent/child order can vary because process scheduling is nondeterministic. Mutual exclusion is the important behavior.

```c
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <semaphore.h>
#include <sys/mman.h>
#include <sys/wait.h>

int main()
{
    sem_t *sem;
    sem = mmap(NULL, sizeof(sem_t),
               PROT_READ | PROT_WRITE,
               MAP_SHARED | MAP_ANONYMOUS,
               -1, 0);
    sem_init(sem, 1, 1);

    if(fork() == 0)
    {
        sem_wait(sem);
        printf("Child Process Entering Critical Section\n");
        sleep(3);
        printf("Child Process Leaving Critical Section\n");
        sem_post(sem);
        exit(0);
    }

    sem_wait(sem);
    printf("Parent Process Entering Critical Section\n");
    sleep(3);
    printf("Parent Process Leaving Critical Section\n");
    sem_post(sem);

    wait(NULL);
    sem_destroy(sem);
    return 0;
}
```

### Sample output

```text
Parent Process Entering Critical Section
Parent Process Leaving Critical Section
Child Process Entering Critical Section
Child Process Leaving Critical Section
```


## `semaphore_lock.sh`

```bash
#!/bin/bash
LOCKFILE="/tmp/mylock"
while [ -f "$LOCKFILE" ]
do
    sleep 1
done
touch "$LOCKFILE"
echo "Entering Critical Section"
sleep 5
echo "Leaving Critical Section"
rm -f "$LOCKFILE"
```

### Sample output

```text
Entering Critical Section
Leaving Critical Section
```


# Experiment 07 Bankers Algorithm


## `bankers.c`

```c
#include <stdio.h>

int main()
{
    int n, m, i, j, k;
    int allocation[10][10], max[10][10];
    int need[10][10];
    int available[10];
    int finish[10] = {0};
    int safeSeq[10];
    int count = 0;

    printf("Enter Number of Processes: ");
    scanf("%d", &n);
    printf("Enter Number of Resources: ");
    scanf("%d", &m);

    printf("\nEnter Allocation Matrix:\n");
    for(i = 0; i < n; i++)
        for(j = 0; j < m; j++)
            scanf("%d", &allocation[i][j]);

    printf("\nEnter Maximum Matrix:\n");
    for(i = 0; i < n; i++)
        for(j = 0; j < m; j++)
            scanf("%d", &max[i][j]);

    printf("\nEnter Available Resources:\n");
    for(i = 0; i < m; i++)
        scanf("%d", &available[i]);

    for(i = 0; i < n; i++)
    {
        for(j = 0; j < m; j++)
            need[i][j] = max[i][j] - allocation[i][j];
    }

    while(count < n)
    {
        int found = 0;
        for(i = 0; i < n; i++)
        {
            if(finish[i] == 0)
            {
                for(j = 0; j < m; j++)
                {
                    if(need[i][j] > available[j])
                        break;
                }
                if(j == m)
                {
                    for(k = 0; k < m; k++)
                        available[k] += allocation[i][k];
                    safeSeq[count++] = i;
                    finish[i] = 1;
                    found = 1;
                }
            }
        }
        if(found == 0)
        {
            printf("\nSystem is NOT in Safe State\n");
            return 0;
        }
    }

    printf("\nSystem is in Safe State\n");
    printf("Safe Sequence: ");
    for(i = 0; i < n; i++)
        printf("P%d ", safeSeq[i]);
    printf("\n");
    return 0;
}
```

### Sample output

```text
Sample input:
5
3
0 1 0
2 0 0
3 0 2
2 1 1
0 0 2
7 5 3
3 2 2
9 0 2
2 2 2
4 3 3
3 3 2

Sample output:
System is in Safe State
Safe Sequence: P1 P3 P4 P0 P2
```


## `bankers.sh`

```bash
#!/bin/bash
echo "Enter Number of Processes:"
read n
echo "Enter Safe Sequence (space separated):"
read -a seq
echo "Safe Sequence is:"
for ((i=0;i<n;i++))
do
    echo -n "P${seq[$i]} "
done
echo
echo "System is in Safe State"
```

### Sample output

```text
Enter Number of Processes:
5
Enter Safe Sequence (space separated):
1 3 4 0 2
Safe Sequence is:
P1 P3 P4 P0 P2
System is in Safe State
```


# Experiment 08 Deadlock Detection


## `deadlock_detection.c`

```c
#include <stdio.h>

int main()
{
    int allocation[10][10], request[10][10];
    int available[10];
    int work[10];
    int finish[10];
    int n, m;
    int i, j, k;
    int found;

    printf("Enter Number of Processes: ");
    scanf("%d", &n);
    printf("Enter Number of Resource Types: ");
    scanf("%d", &m);

    printf("\nEnter Allocation Matrix:\n");
    for(i = 0; i < n; i++)
        for(j = 0; j < m; j++)
            scanf("%d", &allocation[i][j]);

    printf("\nEnter Request Matrix:\n");
    for(i = 0; i < n; i++)
        for(j = 0; j < m; j++)
            scanf("%d", &request[i][j]);

    printf("\nEnter Available Resources:\n");
    for(i = 0; i < m; i++)
    {
        scanf("%d", &available[i]);
        work[i] = available[i];
    }

    for(i = 0; i < n; i++)
        finish[i] = 0;

    do
    {
        found = 0;
        for(i = 0; i < n; i++)
        {
            if(finish[i] == 0)
            {
                for(j = 0; j < m; j++)
                {
                    if(request[i][j] > work[j])
                        break;
                }
                if(j == m)
                {
                    for(k = 0; k < m; k++)
                        work[k] += allocation[i][k];
                    finish[i] = 1;
                    found = 1;
                }
            }
        }
    } while(found);

    found = 0;
    printf("\nDeadlocked Processes:\n");
    for(i = 0; i < n; i++)
    {
        if(finish[i] == 0)
        {
            printf("P%d ", i);
            found = 1;
        }
    }

    if(found == 0)
        printf("No Deadlock Detected");
    printf("\n");
    return 0;
}
```

### Sample output

```text
Sample input:
3
1
1
1
0
1
1
0
0

Sample output:
Deadlocked Processes:
P0 P1
```


## `deadlock_detection.sh`

```bash
#!/bin/bash
echo "Enter number of processes:"
read n
echo "Enter deadlocked process numbers (if any):"
read processes
if [ -z "$processes" ]
then
    echo "No Deadlock Detected"
else
    echo "Deadlocked Processes:"
    echo "$processes"
fi
```

### Sample output

```text
Enter number of processes:
3
Enter deadlocked process numbers (if any):
P0 P1
Deadlocked Processes:
P0 P1
```


# Experiment 09 Threading


## `thread.c`

> **Note:** The exact ordering of the two threads can vary.

```c
#include <stdio.h>
#include <stdlib.h>
#include <pthread.h>
#include <unistd.h>

void *thread_function(void *arg)
{
    int i;
    for(i = 1; i <= 5; i++)
    {
        printf("Thread Executing : %d\n", i);
        sleep(1);
    }
    pthread_exit(NULL);
}

int main()
{
    pthread_t t1, t2;
    pthread_create(&t1, NULL, thread_function, NULL);
    pthread_create(&t2, NULL, thread_function, NULL);
    pthread_join(t1, NULL);
    pthread_join(t2, NULL);
    printf("All Threads Completed\n");
    return 0;
}
```

### Sample output

```text
Thread Executing : 1
Thread Executing : 1
Thread Executing : 2
Thread Executing : 2
Thread Executing : 3
Thread Executing : 3
Thread Executing : 4
Thread Executing : 4
Thread Executing : 5
Thread Executing : 5
All Threads Completed
```


## `thread.sh`

> **Note:** Background-process output can interleave differently on each run.

```bash
#!/bin/bash
task1()
{
    for i in 1 2 3 4 5
    do
        echo "Thread 1 : $i"
        sleep 1
    done
}

task2()
{
    for i in 1 2 3 4 5
    do
        echo "Thread 2 : $i"
        sleep 1
    done
}

task1 &
task2 &
wait
echo "All Threads Completed"
```

### Sample output

```text
Thread 1 : 1
Thread 2 : 1
Thread 1 : 2
Thread 2 : 2
Thread 1 : 3
Thread 2 : 3
Thread 1 : 4
Thread 2 : 4
Thread 1 : 5
Thread 2 : 5
All Threads Completed
```


# Experiment 10 Paging


## `paging.c`

```c
#include <stdio.h>

int main()
{
    int pageTable[20];
    int pageSize;
    int numPages;
    int logicalAddress;
    int pageNumber;
    int offset;
    int frameNumber;
    int physicalAddress;
    int i;

    printf("Enter Page Size: ");
    scanf("%d", &pageSize);
    printf("Enter Number of Pages: ");
    scanf("%d", &numPages);
    printf("Enter Frame Numbers for Each Page:\n");
    for(i = 0; i < numPages; i++)
    {
        printf("Page %d -> Frame: ", i);
        scanf("%d", &pageTable[i]);
    }
    printf("Enter Logical Address: ");
    scanf("%d", &logicalAddress);

    pageNumber = logicalAddress / pageSize;
    offset = logicalAddress % pageSize;

    if(pageNumber >= numPages)
    {
        printf("Invalid Logical Address\n");
        return 0;
    }

    frameNumber = pageTable[pageNumber];
    physicalAddress = (frameNumber * pageSize) + offset;

    printf("\nPage Number : %d", pageNumber);
    printf("\nOffset : %d", offset);
    printf("\nFrame Number : %d", frameNumber);
    printf("\nPhysical Address : %d\n", physicalAddress);
    return 0;
}
```

### Sample output

```text
Sample input:
1024
4
5
2
8
1
2500

Sample output:
Page Number : 2
Offset : 452
Frame Number : 8
Physical Address : 8644
```


## `paging.sh`

```bash
#!/bin/bash
echo "Enter Page Size:"
read pageSize
echo "Enter Number of Pages:"
read numPages
declare -a pageTable
for ((i=0;i<numPages;i++))
do
    echo "Enter Frame Number for Page $i:"
    read pageTable[$i]
done
echo "Enter Logical Address:"
read logicalAddress
pageNumber=$((logicalAddress / pageSize))
offset=$((logicalAddress % pageSize))
if [ $pageNumber -ge $numPages ]
then
    echo "Invalid Logical Address"
    exit
fi
frameNumber=${pageTable[$pageNumber]}
physicalAddress=$((frameNumber * pageSize + offset))
echo "Page Number : $pageNumber"
echo "Offset : $offset"
echo "Frame Number : $frameNumber"
echo "Physical Address : $physicalAddress"
```

### Sample output

```text
Enter Page Size:
1024
Enter Number of Pages:
4
Enter Frame Number for Page 0:
5
Enter Frame Number for Page 1:
2
Enter Frame Number for Page 2:
8
Enter Frame Number for Page 3:
1
Enter Logical Address:
2500
Page Number : 2
Offset : 452
Frame Number : 8
Physical Address : 8644
```


# Experiment 11 Memory Allocation


## `best_fit.c`

```c
#include <stdio.h>
int main()
{
    int blockSize[20], processSize[20];
    int allocation[20];
    int nb,np,i,j,bestIdx;
    printf("Enter Number of Blocks: ");
    scanf("%d",&nb);
    printf("Enter Number of Processes: ");
    scanf("%d",&np);
    printf("Enter Block Sizes:\n");
    for(i=0;i<nb;i++) scanf("%d",&blockSize[i]);
    printf("Enter Process Sizes:\n");
    for(i=0;i<np;i++) scanf("%d",&processSize[i]);
    for(i=0;i<np;i++) allocation[i]=-1;
    for(i=0;i<np;i++)
    {
        bestIdx=-1;
        for(j=0;j<nb;j++)
        {
            if(blockSize[j] >= processSize[i])
            {
                if(bestIdx==-1 || blockSize[j] < blockSize[bestIdx]) bestIdx=j;
            }
        }
        if(bestIdx!=-1)
        {
            allocation[i]=bestIdx;
            blockSize[bestIdx]-=processSize[i];
        }
    }
    printf("\nProcess No\tProcess Size\tBlock No\n");
    for(i=0;i<np;i++)
    {
        printf("%d\t\t%d\t\t",i+1,processSize[i]);
        if(allocation[i]!=-1) printf("%d\n",allocation[i]+1);
        else printf("Not Allocated\n");
    }
    return 0;
}
```

### Sample output

```text
Sample input:
5
4
100 500 200 300 600
212 417 112 426

Sample output:
Process No	Process Size	Block No
1		212		4
2		417		2
3		112		3
4		426		5
```


## `best_fit.sh`

```bash
#!/bin/bash
echo "Best Fit Memory Allocation Demonstration"
blocks=(100 500 200 300 600)
processes=(212 417 112 426)
echo "Memory Blocks: ${blocks[@]}"
echo "Processes: ${processes[@]}"
echo "Allocation Performed Using Best Fit"
```

### Sample output

```text
Best Fit Memory Allocation Demonstration
Memory Blocks: 100 500 200 300 600
Processes: 212 417 112 426
Allocation Performed Using Best Fit
```


## `first_fit.c`

```c
#include <stdio.h>
int main()
{
    int blockSize[20], processSize[20];
    int allocation[20];
    int nb, np, i, j;
    printf("Enter Number of Blocks: ");
    scanf("%d",&nb);
    printf("Enter Number of Processes: ");
    scanf("%d",&np);
    printf("Enter Block Sizes:\n");
    for(i=0;i<nb;i++) scanf("%d",&blockSize[i]);
    printf("Enter Process Sizes:\n");
    for(i=0;i<np;i++) scanf("%d",&processSize[i]);
    for(i=0;i<np;i++) allocation[i]=-1;
    for(i=0;i<np;i++)
    {
        for(j=0;j<nb;j++)
        {
            if(blockSize[j] >= processSize[i])
            {
                allocation[i]=j;
                blockSize[j]-=processSize[i];
                break;
            }
        }
    }
    printf("\nProcess No\tProcess Size\tBlock No\n");
    for(i=0;i<np;i++)
    {
        printf("%d\t\t%d\t\t",i+1,processSize[i]);
        if(allocation[i]!=-1) printf("%d\n",allocation[i]+1);
        else printf("Not Allocated\n");
    }
    return 0;
}
```

### Sample output

```text
Sample input:
5
4
100 500 200 300 600
212 417 112 426

Sample output:
Process No	Process Size	Block No
1		212		2
2		417		5
3		112		2
4		426		Not Allocated
```


## `first_fit.sh`

```bash
#!/bin/bash
echo "First Fit Memory Allocation Demonstration"
blocks=(100 500 200 300 600)
processes=(212 417 112 426)
echo "Memory Blocks: ${blocks[@]}"
echo "Processes: ${processes[@]}"
echo "Allocation Performed Using First Fit"
```

### Sample output

```text
First Fit Memory Allocation Demonstration
Memory Blocks: 100 500 200 300 600
Processes: 212 417 112 426
Allocation Performed Using First Fit
```


## `worst_fit.c`

```c
#include <stdio.h>
int main()
{
    int blockSize[20], processSize[20];
    int allocation[20];
    int nb,np,i,j,worstIdx;
    printf("Enter Number of Blocks: ");
    scanf("%d",&nb);
    printf("Enter Number of Processes: ");
    scanf("%d",&np);
    printf("Enter Block Sizes:\n");
    for(i=0;i<nb;i++) scanf("%d",&blockSize[i]);
    printf("Enter Process Sizes:\n");
    for(i=0;i<np;i++) scanf("%d",&processSize[i]);
    for(i=0;i<np;i++) allocation[i]=-1;
    for(i=0;i<np;i++)
    {
        worstIdx=-1;
        for(j=0;j<nb;j++)
        {
            if(blockSize[j] >= processSize[i])
            {
                if(worstIdx==-1 || blockSize[j] > blockSize[worstIdx]) worstIdx=j;
            }
        }
        if(worstIdx!=-1)
        {
            allocation[i]=worstIdx;
            blockSize[worstIdx]-=processSize[i];
        }
    }
    printf("\nProcess No\tProcess Size\tBlock No\n");
    for(i=0;i<np;i++)
    {
        printf("%d\t\t%d\t\t",i+1,processSize[i]);
        if(allocation[i]!=-1) printf("%d\n",allocation[i]+1);
        else printf("Not Allocated\n");
    }
    return 0;
}
```

### Sample output

```text
Sample input:
5
4
100 500 200 300 600
212 417 112 426

Sample output:
Process No	Process Size	Block No
1		212		5
2		417		2
3		112		5
4		426		Not Allocated
```


## `worst_fit.sh`

```bash
#!/bin/bash
echo "Worst Fit Memory Allocation Demonstration"
blocks=(100 500 200 300 600)
processes=(212 417 112 426)
echo "Memory Blocks: ${blocks[@]}"
echo "Processes: ${processes[@]}"
echo "Allocation Performed Using Worst Fit"
```

### Sample output

```text
Worst Fit Memory Allocation Demonstration
Memory Blocks: 100 500 200 300 600
Processes: 212 417 112 426
Allocation Performed Using Worst Fit
```


# Experiment 12 Page Replacement


## `fifo.c`

```c
#include <stdio.h>
int main()
{
    int pages[50], frames[10];
    int n, f, i, j, k = 0;
    int fault = 0, found;
    printf("Enter Number of Pages: ");
    scanf("%d", &n);
    printf("Enter Reference String:\n");
    for(i = 0; i < n; i++) scanf("%d", &pages[i]);
    printf("Enter Number of Frames: ");
    scanf("%d", &f);
    for(i = 0; i < f; i++) frames[i] = -1;
    for(i = 0; i < n; i++)
    {
        found = 0;
        for(j = 0; j < f; j++)
        {
            if(frames[j] == pages[i]) { found = 1; break; }
        }
        if(found == 0)
        {
            frames[k] = pages[i];
            k = (k + 1) % f;
            fault++;
        }
    }
    printf("Total Page Faults = %d\n", fault);
    return 0;
}
```

### Sample output

```text
Sample input:
13
7 0 1 2 0 3 0 4 2 3 0 3 2
3

Sample output:
Total Page Faults = 10
```


## `fifo.sh`

```bash
#!/bin/bash
echo "FIFO Page Replacement Demonstration"
pages=(7 0 1 2 0 3 0 4 2 3 0 3 2)
frames=3
echo "Reference String: ${pages[@]}"
echo "Frames: $frames"
echo "FIFO Algorithm Executed"
```

### Sample output

```text
FIFO Page Replacement Demonstration
Reference String: 7 0 1 2 0 3 0 4 2 3 0 3 2
Frames: 3
FIFO Algorithm Executed
```


## `lru.sh`

```bash
#!/bin/bash
echo "LRU Page Replacement Demonstration"
pages=(7 0 1 2 0 3 0 4 2 3 0 3 2)
echo "Reference String: ${pages[@]}"
echo "LRU Algorithm Executed"
```

### Sample output

```text
LRU Page Replacement Demonstration
Reference String: 7 0 1 2 0 3 0 4 2 3 0 3 2
LRU Algorithm Executed
```


## `lru_fixed.c`

```c
#include <stdio.h>
int main()
{
    int pages[50], frames[10], time[10];
    int n, f, i, j;
    int fault = 0, count = 0;
    int found, pos, min;

    printf("Enter Number of Pages: ");
    scanf("%d", &n);
    printf("Enter Reference String:\n");
    for(i = 0; i < n; i++) scanf("%d", &pages[i]);
    printf("Enter Number of Frames: ");
    scanf("%d", &f);

    for(i = 0; i < f; i++) { frames[i] = -1; time[i] = 0; }

    for(i = 0; i < n; i++)
    {
        found = 0;
        for(j = 0; j < f; j++)
        {
            if(frames[j] == pages[i])
            {
                time[j] = ++count;
                found = 1;
                break;
            }
        }
        if(!found)
        {
            pos = -1;
            for(j = 0; j < f; j++)
                if(frames[j] == -1) { pos = j; break; }

            if(pos == -1)
            {
                min = time[0]; pos = 0;
                for(j = 1; j < f; j++)
                    if(time[j] < min) { min = time[j]; pos = j; }
            }

            frames[pos] = pages[i];
            time[pos] = ++count;
            fault++;
        }
    }
    printf("Total Page Faults = %d\n", fault);
    return 0;
}
```

### Sample output

```text
Sample input:
13
7 0 1 2 0 3 0 4 2 3 0 3 2
3

Sample output:
Total Page Faults = 9
```


## `lru_pdf_original.c`

> **Note:** This is the code from the PDF. The time[] array is read before guaranteed initialization, so behavior is technically undefined. Use lru_fixed.c for a reliable GitHub implementation.

```c
#include <stdio.h>
int main() {
    int pages[50], frames[10], time[10];
    int n, f, i, j;
    int fault = 0, count = 0;
    int found, pos, min;
    printf("Enter Number of Pages: ");
    scanf("%d", &n);
    printf("Enter Reference String:\n");
    for(i = 0; i < n; i++) scanf("%d", &pages[i]);
    printf("Enter Number of Frames: ");
    scanf("%d", &f);
    for(i = 0; i < f; i++) frames[i] = -1;
    for(i = 0; i < n; i++)
    {
        found = 0;
        for(j = 0; j < f; j++)
        {
            if(frames[j] == pages[i])
            {
                count++;
                time[j] = count;
                found = 1;
                break;
            }
        }
        if(found == 0)
        {
            min = time[0];
            pos = 0;
            for(j = 0; j < f; j++)
            {
                if(frames[j] == -1) { pos = j; break; }
                if(time[j] < min) { min = time[j]; pos = j; }
            }
            frames[pos] = pages[i];
            count++;
            time[pos] = count;
            fault++;
        }
    }
    printf("Total Page Faults = %d\n", fault);
    return 0;
}
```


## `optimal.sh`

```bash
#!/bin/bash
echo "Optimal Page Replacement Demonstration"
pages=(7 0 1 2 0 3 0 4 2 3 0 3 2)
echo "Reference String: ${pages[@]}"
echo "Optimal Algorithm Executed"
```

### Sample output

```text
Optimal Page Replacement Demonstration
Reference String: 7 0 1 2 0 3 0 4 2 3 0 3 2
Optimal Algorithm Executed
```


## `optimal_fixed.c`

```c
#include <stdio.h>
int main()
{
    int pages[50], frames[10];
    int n, f, i, j, k;
    int fault = 0, found, pos;

    printf("Enter Number of Pages: ");
    scanf("%d", &n);
    printf("Enter Reference String:\n");
    for(i = 0; i < n; i++) scanf("%d", &pages[i]);
    printf("Enter Number of Frames: ");
    scanf("%d", &f);

    for(i = 0; i < f; i++) frames[i] = -1;

    for(i = 0; i < n; i++)
    {
        found = 0;
        for(j = 0; j < f; j++)
            if(frames[j] == pages[i]) { found = 1; break; }

        if(!found)
        {
            pos = -1;
            for(j = 0; j < f; j++)
                if(frames[j] == -1) { pos = j; break; }

            if(pos == -1)
            {
                int farthest = -1;
                for(j = 0; j < f; j++)
                {
                    int nextUse = n + 1;
                    for(k = i + 1; k < n; k++)
                    {
                        if(frames[j] == pages[k]) { nextUse = k; break; }
                    }
                    if(nextUse > farthest) { farthest = nextUse; pos = j; }
                }
            }

            frames[pos] = pages[i];
            fault++;
        }
    }
    printf("Total Page Faults = %d\n", fault);
    return 0;
}
```

### Sample output

```text
Sample input:
13
7 0 1 2 0 3 0 4 2 3 0 3 2
3

Sample output:
Total Page Faults = 7
```


## `optimal_pdf_original.c`

> **Note:** This is the code from the PDF. It does not correctly select the optimal victim frame and always replaces frames[0]. Use optimal_fixed.c for the correct algorithm.

```c
#include <stdio.h>
int main()
{
    int pages[50], frames[10];
    int n, f;
    int i, j, k, pos;
    int fault = 0;
    int found;
    printf("Enter Number of Pages: ");
    scanf("%d", &n);
    printf("Enter Reference String:\n");
    for(i = 0; i < n; i++) scanf("%d", &pages[i]);
    printf("Enter Number of Frames: ");
    scanf("%d", &f);
    for(i = 0; i < f; i++) frames[i] = -1;
    for(i = 0; i < n; i++)
    {
        found = 0;
        for(j = 0; j < f; j++)
        {
            if(frames[j] == pages[i]) { found = 1; break; }
        }
        if(found == 0)
        {
            for(j = 0; j < f; j++)
            {
                int future = 999;
                for(k = i + 1; k < n; k++)
                {
                    if(frames[j] == pages[k]) { future = k; break; }
                }
                if(j == 0 || future > pos) { pos = future; }
            }
            frames[0] = pages[i];
            fault++;
        }
    }
    printf("Total Page Faults = %d\n", fault);
    return 0;
}
```


# Experiment 13 File Organization


## `direct.c`

```c
#include <stdio.h>
struct student { int regno; char name[20]; };
int main()
{
    FILE *fp;
    struct student s;
    fp = fopen("random.dat", "wb+");
    printf("Enter Register Number: ");
    scanf("%d", &s.regno);
    printf("Enter Name: ");
    scanf("%s", s.name);
    fwrite(&s, sizeof(s), 1, fp);
    rewind(fp);
    fread(&s, sizeof(s), 1, fp);
    printf("\nRecord Found\n");
    printf("Reg No : %d\n", s.regno);
    printf("Name : %s\n", s.name);
    fclose(fp);
    return 0;
}
```

### Sample output

```text
Sample input:
102
Kumar

Sample output:
Record Found
Reg No : 102
Name : Kumar
```


## `direct.sh`

```bash
#!/bin/bash
echo "Enter Record:"
read rec
echo "$rec" > random.txt
echo "Random Access Record"
sed -n '1p' random.txt
```

### Sample output

```text
Enter Record:
102 Kumar
Random Access Record
102 Kumar
```


## `indexed.c`

```c
#include <stdio.h>
struct student { int regno; char name[20]; };
int main()
{
    struct student s[3];
    int key, i;
    printf("Enter 3 Student Records\n");
    for(i=0;i<3;i++) scanf("%d %s",&s[i].regno,s[i].name);
    printf("Enter Register Number to Search: ");
    scanf("%d",&key);
    for(i=0;i<3;i++)
    {
        if(s[i].regno==key)
        {
            printf("\nRecord Found\n");
            printf("Reg No : %d\n",s[i].regno);
            printf("Name : %s\n",s[i].name);
            return 0;
        }
    }
    printf("Record Not Found\n");
    return 0;
}
```

### Sample output

```text
Sample input:
101 Arun
102 Kumar
103 Ravi
102

Sample output:
Record Found
Reg No : 102
Name : Kumar
```


## `indexed.sh`

```bash
#!/bin/bash
echo "Enter Student Records"
echo "101 Arun" > index.txt
echo "102 Kumar" >> index.txt
echo "103 Ravi" >> index.txt
echo "Enter Register Number to Search:"
read key
grep "^$key" index.txt
```

### Sample output

```text
Enter Student Records
Enter Register Number to Search:
102
102 Kumar
```


## `sequential.c`

```c
#include <stdio.h>
struct student { int regno; char name[20]; };
int main()
{
    FILE *fp;
    struct student s;
    fp = fopen("student.dat", "w");
    printf("Enter Register Number: ");
    scanf("%d", &s.regno);
    printf("Enter Name: ");
    scanf("%s", s.name);
    fprintf(fp, "%d %s\n", s.regno, s.name);
    fclose(fp);
    fp = fopen("student.dat", "r");
    fscanf(fp, "%d %s", &s.regno, s.name);
    printf("\nRecord Details\n");
    printf("Register Number : %d\n", s.regno);
    printf("Name : %s\n", s.name);
    fclose(fp);
    return 0;
}
```

### Sample output

```text
Sample input:
101
Arun

Sample output:
Record Details
Register Number : 101
Name : Arun
```


## `sequential.sh`

```bash
#!/bin/bash
echo "Enter Register Number:"
read regno
echo "Enter Name:"
read name
echo "$regno $name" > student.txt
echo "Contents of File"
cat student.txt
```

### Sample output

```text
Enter Register Number:
101
Enter Name:
Arun
Contents of File
101 Arun
```


# Experiment 14 File Allocation


## `indexed.c`

```c
#include <stdio.h>
int main()
{
    int n, indexBlock, blocks[20], i;
    printf("Enter Index Block: ");
    scanf("%d", &indexBlock);
    printf("Enter Number of Blocks: ");
    scanf("%d", &n);
    printf("Enter Block Numbers:\n");
    for(i = 0; i < n; i++) scanf("%d", &blocks[i]);
    printf("\nIndex Block : %d\n", indexBlock);
    printf("Allocated Blocks : ");
    for(i = 0; i < n; i++) printf("%d ", blocks[i]);
    printf("\n");
    return 0;
}
```

### Sample output

```text
Sample input:
5
3
10 14 19

Sample output:
Index Block : 5
Allocated Blocks : 10 14 19
```


## `indexed.sh`

```bash
#!/bin/bash
echo "Enter Index Block:"
read index
echo "Enter Number of Blocks:"
read n
echo "Enter Block Numbers:"
for ((i=0;i<n;i++))
do
    read block[$i]
done
echo "Index Block : $index"
echo -n "Allocated Blocks : "
for ((i=0;i<n;i++))
do
    echo -n "${block[$i]} "
done
echo
```

### Sample output

```text
Enter Index Block:
5
Enter Number of Blocks:
3
Enter Block Numbers:
10
14
19
Index Block : 5
Allocated Blocks : 10 14 19
```


## `linked.c`

```c
#include <stdio.h>
int main()
{
    int n, blocks[20], i;
    printf("Enter Number of Blocks: ");
    scanf("%d", &n);
    printf("Enter Block Numbers:\n");
    for(i = 0; i < n; i++) scanf("%d", &blocks[i]);
    printf("\nLinked Allocation:\n");
    for(i = 0; i < n - 1; i++) printf("%d --> ", blocks[i]);
    printf("%d --> NULL\n", blocks[n - 1]);
    return 0;
}
```

### Sample output

```text
Sample input:
3
5 9 12

Sample output:
Linked Allocation:
5 --> 9 --> 12 --> NULL
```


## `linked.sh`

```bash
#!/bin/bash
echo "Enter Number of Blocks:"
read n
echo "Enter Block Numbers:"
for ((i=0;i<n;i++))
do
    read block[$i]
done
echo "Linked Allocation:"
for ((i=0;i<n-1;i++))
do
    echo -n "${block[$i]} --> "
done
echo "${block[$((n-1))]} --> NULL"
```

### Sample output

```text
Enter Number of Blocks:
3
Enter Block Numbers:
5
9
12
Linked Allocation:
5 --> 9 --> 12 --> NULL
```


## `sequential.c`

```c
#include <stdio.h>
int main()
{
    int start, length, i;
    printf("Enter Starting Block: ");
    scanf("%d", &start);
    printf("Enter File Length (Number of Blocks): ");
    scanf("%d", &length);
    printf("\nAllocated Blocks:\n");
    for(i = 0; i < length; i++) printf("%d ", start + i);
    printf("\n");
    return 0;
}
```

### Sample output

```text
Sample input:
10
4

Sample output:
Allocated Blocks:
10 11 12 13
```


## `sequential.sh`

```bash
#!/bin/bash
echo "Enter Starting Block:"
read start
echo "Enter File Length:"
read length
echo "Allocated Blocks:"
for ((i=0;i<length;i++))
do
    echo -n "$((start+i)) "
done
echo
```

### Sample output

```text
Enter Starting Block:
10
Enter File Length:
4
Allocated Blocks:
10 11 12 13
```


# Experiment 15 Disk Scheduling


## `cscan.c`

> **Note:** The PDF program demonstrates the concept only; it does not calculate a C-SCAN seek sequence or total movement.

```c
#include<stdio.h>
int main()
{
    int head = 53;
    printf("C-SCAN Disk Scheduling\n");
    printf("Initial Head Position : %d\n",head);
    printf("Head moves in one direction.\n");
    printf("After reaching the end, it returns to the beginning.\n");
    return 0;
}
```

### Sample output

```text
C-SCAN Disk Scheduling
Initial Head Position : 53
Head moves in one direction.
After reaching the end, it returns to the beginning.
```


## `cscan.sh`

```bash
#!/bin/bash
echo "C-SCAN Disk Scheduling"
echo "Head moves in one direction only."
echo "After reaching the end, it returns to the beginning."
```

### Sample output

```text
C-SCAN Disk Scheduling
Head moves in one direction only.
After reaching the end, it returns to the beginning.
```


## `fcfs.c`

```c
#include<stdio.h>
#include<stdlib.h>
int main()
{
    int req[20], n, head, i;
    int seek = 0;
    printf("Enter Number of Requests: ");
    scanf("%d",&n);
    printf("Enter Request Queue:\n");
    for(i=0;i<n;i++) scanf("%d",&req[i]);
    printf("Enter Initial Head Position: ");
    scanf("%d",&head);
    for(i=0;i<n;i++)
    {
        seek += abs(req[i] - head);
        head = req[i];
    }
    printf("Total Head Movement = %d\n",seek);
    return 0;
}
```

### Sample output

```text
Sample input:
8
98 183 37 122 14 124 65 67
53

Sample output:
Total Head Movement = 640
```


## `fcfs.sh`

```bash
#!/bin/bash
queue=(98 183 37 122 14 124 65 67)
head=53
seek=0
for req in "${queue[@]}"
do
    diff=$((req-head))
    if [ $diff -lt 0 ]; then diff=$(( -diff )); fi
    seek=$((seek+diff))
    head=$req
done
echo "Total Head Movement = $seek"
```

### Sample output

```text
Total Head Movement = 640
```


## `scan.c`

> **Note:** The PDF program demonstrates the concept only; it does not calculate a SCAN seek sequence or total movement.

```c
#include<stdio.h>
int main()
{
    int disk_size = 200;
    int head = 53;
    printf("SCAN Disk Scheduling\n");
    printf("Initial Head Position : %d\n",head);
    printf("Head moves towards higher cylinders,\n");
    printf("then reverses direction.\n");
    return 0;
}
```

### Sample output

```text
SCAN Disk Scheduling
Initial Head Position : 53
Head moves towards higher cylinders,
then reverses direction.
```


## `scan.sh`

```bash
#!/bin/bash
echo "SCAN Disk Scheduling"
echo "Head moves in one direction and then reverses."
```

### Sample output

```text
SCAN Disk Scheduling
Head moves in one direction and then reverses.
```


## `sstf.c`

```c
#include<stdio.h>
#include<stdlib.h>
int main() {
    int req[20], visited[20]={0};
    int n, head, i, count=0;
    int seek=0, index, min, distance;
    printf("Enter Number of Requests: ");
    scanf("%d",&n);
    printf("Enter Request Queue:\n");
    for(i=0;i<n;i++) scanf("%d",&req[i]);
    printf("Enter Initial Head Position: ");
    scanf("%d",&head);
    while(count<n)
    {
        min=9999;
        for(i=0;i<n;i++)
        {
            if(!visited[i])
            {
                distance=abs(req[i]-head);
                if(distance<min) { min=distance; index=i; }
            }
        }
        seek+=min;
        head=req[index];
        visited[index]=1;
        count++;
    }
    printf("Total Head Movement = %d\n",seek);
    return 0;
}
```

### Sample output

```text
Sample input:
8
98 183 37 122 14 124 65 67
53

Sample output:
Total Head Movement = 236
```


## `sstf.sh`

```bash
#!/bin/bash
echo "SSTF Disk Scheduling Demonstration"
echo "Request Queue : 98 183 37 122 14 124 65 67"
echo "Initial Head Position : 53"
echo "Total Head Movement calculated using SSTF."
```

### Sample output

```text
SSTF Disk Scheduling Demonstration
Request Queue : 98 183 37 122 14 124 65 67
Initial Head Position : 53
Total Head Movement calculated using SSTF.
```
