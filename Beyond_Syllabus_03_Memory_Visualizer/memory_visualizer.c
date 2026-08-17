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
