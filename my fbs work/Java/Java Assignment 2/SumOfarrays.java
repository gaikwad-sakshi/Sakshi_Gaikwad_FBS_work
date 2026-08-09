import java.util.Scanner;

class SumOfarrays{
public static void main(String[]args){
Scanner sc = new Scanner(System.in);

int [] crr = new int[5];
int [] arr = new int[5];
int [] brr = new int[5];

System.out.print("Enter Elements of arr:");
for(int i=0; i<arr.length; i++){
arr[i] = sc.nextInt();
}
System.out.print("Enter Elements of brr:");
for(int i=0; i<brr.length; i++){
brr[i] = sc.nextInt();
}
for(int i=0; i<arr.length; i++){
crr[i] = arr[i] + brr[i];
}
System.out.print("Sum of Arrays :");
for(int i=0; i<arr.length; i++){

System.out.print(" " + crr[i]);
}
}
}