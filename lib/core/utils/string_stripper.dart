String? getFirstName(String? name) {
  if (name == null) return null;

  final firstName = name.trim().split(' ')[0];

  return firstName.length > 15 ? firstName.substring(0, 14) : firstName;
}
