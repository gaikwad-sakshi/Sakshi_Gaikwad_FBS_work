import java.util.Scanner;
class Reverse{
public static void main(String args[]){
Scanner sc = new Scanner(System.in);

int [] arr = new int[6];
int [] rev = new int[6];
System.out.print("Enter Elements:");
for(int i=0; i<arr.length; i++){
arr[i] = sc.nextInt();

}
System.out.println();



for(int i =0; i<arr.length; i++){
 rev[i] = arr[arr.length-1-i];
}
System.out.print("Reversed Array: ");
for(int i =0; i<arr.length; i++){
System.out.print(" "+ rev[i]);


}
}
}

