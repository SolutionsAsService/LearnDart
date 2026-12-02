// When ?. meets null, the rest of the chain is skipped, not just one step.
class Address {
  Address(this.street);
  final String street;
}

class Person {
  Person(this.address);
  final Address address; // never null
}

Person? find(bool present) => present ? Person(Address('Main Street')) : null;
String? maybeText(bool present) => present ? ' padded ' : null;

void main() {
  Person? nobody = find(false);
  Person? somebody = find(true);

  // `address` and `street` are non-nullable, so one ?. is enough.
  print(nobody?.address.street.length);
  print(somebody?.address.street.length);

  // Parentheses end the short-circuit. Inside them the chain gives null,
  // and then .toString() runs on that null.
  String? text = maybeText(false);
  print(text?.trim().toString().length);
  print((text?.trim()).toString().length);
}
