import 'bank_account.dart';

class Client {
  String name;
  String address;
  String phone;
  BankAccount? account; // client -> account

  Client(this.name, this.address, this.phone);

  @override
  String toString() => 'Name: $name, Address: $address, Phone: $phone';
}
