import java.util.Scanner;

class Sum{
public static void main(String [] args){
Scanner sc = new Scanner(System.in);
int [] arr = new int[5];
int sum=0;

System.out.print("Enter Elements:");
for(int i=0; i<arr.length; i++){
arr[i] = sc.nextInt();
}
for(int i=0; i<arr.length; i++){
  sum += arr[i];
}
System.out.print("Sum ="+sum);
}
}

