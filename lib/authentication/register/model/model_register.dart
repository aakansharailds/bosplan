class RegisterRequest {
  final String organisationName;
  final String employeesize;
  final String fullname;
  final String email;
  final String password;
  final String phone;
  final String jobRole;

  RegisterRequest({
    required this.organisationName,
    required this.employeesize,
    required this.fullname,
    required this.email,
    required this.password,
    required this.phone,
    required this.jobRole,
  });

  Map<String, dynamic> toJson() {
    return {
      "organization_name": organisationName,
      "employee_size": employeesize,
      "full_name": fullname,
      "email": email,
      "password": password,
      "phone": phone,
      "job_role": jobRole,
    };
  }
}
