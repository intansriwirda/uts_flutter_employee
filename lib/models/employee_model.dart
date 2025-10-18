class Employee {
  final String? id;
  final String? name;
  final String? position;
  final String? phone;
  final String? email;
  final String? address;
  final String? createdAt;

  Employee({
    this.id,
    this.name,
    this.position,
    this.phone,
    this.email,
    this.address,
    this.createdAt,
  });

  factory Employee.fromJson(Map<String, dynamic> json) {
    return Employee(
      id: json['id']?.toString(),
      name: json['name'],
      position: json['position'],
      phone: json['phone'],
      email: json['email'],
      address: json['address'],
      createdAt: json['created_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'position': position,
      'phone': phone,
      'email': email,
      'address': address,
      'created_at': createdAt,
    };
  }
}
