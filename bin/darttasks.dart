//task1
//=======================================================================================================
/*import 'dart:io';

void main() {
int balance = 1000;
do {
stdout.write("\nWelcome to Simple ATM\n");
stdout.write("Choose an option:\n");
stdout.write("1. Check Balance\n");
stdout.write("2. Withdraw\n");
stdout.write("3. Deposit\n");
stdout.write("4. Exit\n\n");
stdout.write("Enter choice: ");
int? choice = int.tryParse(stdin.readLineSync()!);
if (choice == null) {
stdout.write("Invalid input! Please enter a number (from 1 to 4)");
continue;
}
if (choice == 1) {
stdout.write("Your Balance Is $balance \n");
} else if (choice == 2) {
stdout.write("Enter amount to withdraw: ");
int? withdraw = int.tryParse(stdin.readLineSync()!);
if (withdraw == null || withdraw <= 0) {
stdout.write("Invalid input! OR (enter a number greater than 0)\n");
} else if (withdraw > balance) {
stdout.write(
"Insufficient balance! Your current balance is $balance\n",
);
} else {
balance = balance - withdraw;
stdout.write(
"Your Withdraw is $withdraw \nWithdraw successful! Your Current balance is $balance\n",
);
}
} else if (choice == 3) {
stdout.write("Enter amount to deposit: ");
int? deposit = int.tryParse(stdin.readLineSync()!);
if (deposit == null || deposit <= 0) {
stdout.write("Invalid input! OR (enter a number greater than 0)\n");
} else {
balance = balance + deposit;
stdout.write(
"Your deposit is $deposit \nDeposit successful! Your Current balance is $balance\n",
);
}
} else if (choice == 4) {
stdout.write("Thank you for using the ATM!");
break;
} else {
stdout.write("Invalid input! Please enter a number (from 1 to 4)\n");
}
} while (true);
}
*/


//task2

//=======================================================================================================
/*import 'dart:io';

void main(){
stdout.write("Enter number of hours : ");
int? hours = int.parse(stdin.readLineSync()!);
int cost=0;
bool isWeekEnd =true;
switch (hours){
case 1:
case 2:
stdout.write("Is Free");
case int h when (hours>=3 && hours <=5) :
switch(isWeekEnd){
case true:
cost=(10*(hours-2));
cost+=50;
case false:
cost=(10*(hours-2));
}
stdout.write("The cost is $cost\$");
case int h when hours>=6 :
switch(isWeekEnd){
case true:
cost=(3*10+(((hours-2)-3)*20));
cost+=50;
case false:
cost=(3*10+(((hours-2)-3)*20)) ;
}
stdout.write("The cost is $cost\$");


}
}
*/

//task3
//=======================================================================================================

/*import 'dart:io';

void main() {
stdout.write("Enter speed limit : ");
int? speedLimit = int.parse(stdin.readLineSync()!);
stdout.write("Enter actual speed : ");
int? speedActual = int.parse(stdin.readLineSync()!);
stdout.write("Do you have a license yes/no ?");
String license = stdin.readLineSync()!.toLowerCase();
int fine = 0;
int speed = speedActual - speedLimit;
if (speed > 20) {
fine = 1000;
} else if (speed >= 1 && speed <= 20) {
fine = 500;
} else {
fine = 0;
}
if (license == 'no') {
fine += 500;
}

stdout.write("Total fine: $fine\$");
}
*/

//task4
//=======================================================================================================

/*import 'dart:io';

void menu() {
stdout.writeln("""

Press 1 to add new product
Press 2 to show all products
Press 3 to update product quantity
Press 4 to buy products
Press 5 to show all invoices
Press 6 to exit
""");
}

dynamic handleInput({
String prompt = " Enter value : ",
dynamic Function(String)? casting,
}) {
print(prompt);
while (true) {
String input = stdin.readLineSync() ?? '';
if (input.isEmpty) {
print('Invalid input. Please try again.');
} else {
var castedValue = casting == null ? input : casting(input);
if (castedValue == null) {
print('Invalid input. Please try again.');
} else {
return castedValue;
}
}
}
}

void main() {
List<Map<String, dynamic>> products = [];
Map<String, List<Map<String, dynamic>>> invoice = {};
bool found1 = false;
while (true) {
stdout.writeln("\t\t*** Welcome to Smart Grocery System ***");
menu();
int input = handleInput(
prompt: "Enter your choice: ",
casting: (String input) {
int value = int.tryParse(input) ?? 0;
return (value >= 1 && value <= 6) ? value : null;
},
);
if (input == 1) {
String proName = handleInput(prompt: "Enter your product name:");
double price = handleInput(
prompt: "Enter your price: ",
casting: (String input) {
double value = double.tryParse(input) ?? 0;
return (value > 0) ? value : null;
},
);
double quantity = handleInput(
prompt: "Enter your quantity: ",
casting: (String input) {
double value = double.tryParse(input) ?? 0;
return (value > 0) ? value : null;
},
);
products.add({"name": proName, "price": price, "Qty": quantity});
stdout.writeln("Product added successfully!");
} else if (input == 2) {
if (products.isEmpty) {
stdout.writeln("Products is empty!!");
} else {
stdout.writeln("Product List : ");
for (int i = 0; i < products.length; i++) {
stdout.writeln("${i + 1} . ${products[i]}");
}
}
} else if (input == 3) {
stdout.writeln("Enter Product name : ");
String proName = handleInput();
for (var item in products) {
if (item['name'] == proName) {
double updateQuantity = handleInput(
prompt: "Enter your quantity: ",
casting: (String input) {
double value = double.tryParse(input) ?? 0;
return (value > 0) ? value : null;
},
);
item['Qty'] = updateQuantity;
stdout.writeln("Product updated!!");
found1 = true;
break;
}
}
if (!found1) {
stdout.writeln("product not found!!");
}
} else if (input == 4) {
if (products.isEmpty) {
print("No products available to buy!");
continue;
}
String name = handleInput(prompt: "Enter customer name: ");
stdout.write("Enter product name: ");
String proName = handleInput();
bool found2 = false;
for (var item in products) {
if (item['name'] == proName) {
found2 = true;
stdout.write("Enter quantity: ");
double quantity = handleInput(
prompt: "Enter quantity: ",
casting: (String input) {
double value = double.tryParse(input) ?? 0;
return (value > 0) ? value : null;
},
);
if (item['Qty'] < quantity) {
print("Not enough quantity in stock!");
} else {
num total = quantity * item['price'];
item['Qty'] -= quantity;
print("Total Price: $total");
if (invoice.containsKey(name)) {
invoice[name]!.add({
'productName': proName,
'quantity': quantity,
'price': item['price'],
'total price': total,
});
} else {
invoice[name] = [
{
'productName': proName,
'quantity': quantity,
'price': item['price'],
'total price': total,
},
];
}
print("Invoice saved successfully!");
}
break;
}
}
if (!found2) print("Product not found!");
} else if (input == 5) {
if (invoice.isEmpty) {
stdout.writeln("No invoices!");
} else {
stdout.writeln("All Invoices");
invoice.forEach((customer, items) {
print("Customer:$customer");
num total = 0;
for (var item in items) {
print(
" - ${item['productName']} x${item['quantity']} = ${item['total price']}",
);
total += item['total price'];
}
print("Total : $total");
});
}
} else if (input == 6) {
stdout.writeln("Thank you for shopping with us!");
break;
} else {
stdout.writeln("Invalid choice! Try again.\n");
}
}
}
*/

//task5
//=======================================================================================================
/*import 'dart:io';

void menu() {
stdout.write("""
press 1 to book new seat
press 2 to show the theater seats
press 3 to show users data
press 4 to exit
""");
}

void main() {
stdout.write("\t\t*** Welcome To Our Theater ***\n");

List<List<String>> seats = List.generate(5, (_) => List.generate(5, (_) => 'E'),);
Map<String, Map<String, String>> bookings = {};
while (true) {
menu();
stdout.write("Enter your choice: ");
int? input = int.tryParse(stdin.readLineSync() ?? '');

if (input == 1) {
stdout.write("Enter row number (1-5): ");
int? row = int.tryParse(stdin.readLineSync() ?? '');
stdout.write("Enter column number (1-5): ");
int? column = int.tryParse(stdin.readLineSync() ?? '');

if (row == null  ||column == null  || row < 1 ||  row > 5  || column < 1 || column > 5) {
stdout.write("Invalid seat position!");
continue;
}
if (seats[row - 1][column - 1] == 'B') {
print("Seat already booked!");
} else {
stdout.write("Enter your name: ");
String name = stdin.readLineSync() ?? '';
stdout.write("Enter your number: ");
String number = stdin.readLineSync() ?? '';
seats[row - 1][column - 1] = 'B';
bookings["$row,$column"] = {"name": name, "number": number};
print("Seat booked successfully!\n");
}
} else if (input == 2) {
print("\nTheater Seats:");
for (var row in seats) {
print(row.join(' '));
}
print("");
} else if (input == 3) {
print("\nUsers Booking Details:");
if (bookings.isEmpty) {
print("No bookings yet.\n");
} else {
bookings.forEach((seat, data) {
print("Seat $seat: ${data['name']} - ${data['number']}");
});
print("");
}
} else if (input == 4) {
print("\nSee You Back!");
break;
} else {
print("Invalid choice! Try again.\n");
}
}
}
*/

//task6
//=======================================================================================================
/*import 'dart:io';

abstract class BaseProduct {
String name;
double price;
double quantity;

BaseProduct(this.name, this.price, this.quantity);

void updateQuantity(double newQty);
double totalPrice(double qty);
void displayInfo();
}

class Product extends BaseProduct {
Product(String name, double price, double quantity)
    : super(name, price, quantity);

@override
void updateQuantity(double newQty) {
quantity = newQty;
}

@override
double totalPrice(double qty) => price * qty;

@override
void displayInfo() {
print('Product → Name: $name | Price: $price | Qty: $quantity');
}

@override
String toString() => 'Product: $name | Price: $price | Qty: $quantity';
}

class PerishableProduct extends Product {
DateTime expiryDate;

PerishableProduct(
String name,
double price,
double quantity,
this.expiryDate,
) : super(name, price, quantity);

bool isExpired() {
return DateTime.now().isAfter(expiryDate);
}

@override
void displayInfo() {
print(
'Perishable → Name: $name | Price: $price | Qty: $quantity | Expiry: ${expiryDate.toString().split(" ").first}');
}

@override
String toString() =>
'Perishable Product: $name | Price: $price | Qty: $quantity | Expiry: ${expiryDate.toString().split(" ").first}';
}

class Invoice {
String customerName;
List<Map<String, dynamic>> items = [];

Invoice(this.customerName);

void addItem(BaseProduct product, double quantity) {
double total = product.totalPrice(quantity);
items.add({
'productName': product.name,
'quantity': quantity,
'price': product.price,
'totalPrice': total,
});
}

double get totalPrice =>
items.fold(0, (sum, item) => sum + item['totalPrice']);

void showInvoice() {
print("Customer: $customerName");
for (var item in items) {
print(
" - ${item['productName']} x${item['quantity']} = ${item['totalPrice']}");
}
print("Total: $totalPrice\n");
}
}

class GrocerySystem {
List<BaseProduct> products = [];
List<Invoice> invoices = [];

void menu() {
print("""
===========================
   SMART GROCERY SYSTEM
===========================
1. Add new product
2. Show all products
3. Update product quantity
4. Buy products
5. Show all invoices
6. Exit
===========================
""");
}

void addProduct() {
stdout.write("Is it perishable? (yes/no): ");
String type = stdin.readLineSync()!.toLowerCase();

stdout.write("Enter product name: ");
String name = stdin.readLineSync()!;
stdout.write("Enter price: ");
double price = double.parse(stdin.readLineSync()!);
stdout.write("Enter quantity: ");
double qty = double.parse(stdin.readLineSync()!);

if (type == 'yes') {
stdout.write("Enter expiry date (yyyy-mm-dd): ");
DateTime expiry = DateTime.parse(stdin.readLineSync()!);
products.add(PerishableProduct(name, price, qty, expiry));
} else {
products.add(Product(name, price, qty));
}

print("Product added successfully!\n");
}

void showProducts() {
if (products.isEmpty) {
print("No products available!\n");
return;
}
print("\nAll Products:");
for (var p in products) {
p.displayInfo();
}
print("");
}

void updateProduct() {
stdout.write("Enter product name to update: ");
String name = stdin.readLineSync()!;
for (var product in products) {
if (product.name == name) {
stdout.write("Enter new quantity: ");
double qty = double.parse(stdin.readLineSync()!);
product.updateQuantity(qty);
print("Quantity updated!\n");
return;
}
}
print("Product not found!\n");
}

void buyProduct() {
if (products.isEmpty) {
print("No products to buy!\n");
return;
}

stdout.write("Enter customer name: ");
String customer = stdin.readLineSync()!;
var invoice = Invoice(customer);
stdout.write("Enter product name: ");
String name = stdin.readLineSync()!;
BaseProduct? selected;

for (var p in products) {
if (p.name == name) {
selected = p;
break;
}
}

if (selected == null) {
print("Product not found!\n");
return;
}

if (selected is PerishableProduct && selected.isExpired()) {
print("This product is expired! Can't be sold.\n");
return;
}

stdout.write("Enter quantity: ");
double qty = double.parse(stdin.readLineSync()!);

if (qty > selected.quantity) {
print("Not enough stock!\n");
return;
}

selected.quantity -= qty;
invoice.addItem(selected, qty);
invoices.add(invoice);
print("Purchase completed!\n");
}

void showInvoices() {
if (invoices.isEmpty) {
print("No invoices yet!\n");
return;
}
for (var inv in invoices) {
inv.showInvoice();
}
}

void start() {
while (true) {
menu();
stdout.write("Enter your choice: ");
int choice = int.tryParse(stdin.readLineSync()!) ?? 0;

switch (choice) {
case 1:
addProduct();
break;
case 2:
showProducts();
break;
case 3:
updateProduct();
break;
case 4:
buyProduct();
break;
case 5:
showInvoices();
break;
case 6:
print("Thank you for shopping!");
return;
default:
print("Invalid choice!\n");
}
}
}
}

void main() {
GrocerySystem system = GrocerySystem();
system.start();
}
*/