import java.util.Scanner;

class Prime{
public static void main(String [] args){
Scanner sc = new Scanner(System.in);

int [] arr = new int[6];

System.out.print("Enter elements:");
for(int i=0; i<arr.length; i++){
   arr[i]= sc.nextInt();
}

System.out.print("Prime Numbers are:");
 for(int i=0; i<arr.length; i++){
   int num = arr[i];
   int count =0;
for(int j=1; j<=num; j++){
 if(num%j==0)
 count++;
 }

if(count==2)
System.out.print(num+" ");
}
}
}