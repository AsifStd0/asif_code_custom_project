class ValidatorHelper {
  // Validate email
  static String? validateEmail(String? email) {
    if (email == null || email.isEmpty) {
      return 'Email is required';
    }

    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(email)) {
      return 'Enter a valid email';
    }

    return null;
  }

  // Validate password (min 6 chars)
  static String? validatePassword(String? password) {
    if (password == null || password.isEmpty) {
      return 'Password is required';
    }

    if (password.length < 6) {
      return 'Password must be at least 6 characters';
    }

    return null;
  }

  // Validate phone number (Pakistan format)
  static String? validatePhoneNumber(String? phone) {
    if (phone == null || phone.isEmpty) {
      return 'Phone number is required';
    }

    final phoneRegex = RegExp(r'^03[0-9]{9}$');
    if (!phoneRegex.hasMatch(phone)) {
      return 'Enter a valid Pakistani number (03XXXXXXXXX)';
    }

    return null;
  }

  // Validate name (letters only)
  static String? validateName(String? name) {
    if (name == null || name.isEmpty) {
      return 'Name is required';
    }

    if (name.length < 2) {
      return 'Name must be at least 2 characters';
    }

    final nameRegex = RegExp(r'^[a-zA-Z\s]+$');
    if (!nameRegex.hasMatch(name)) {
      return 'Name can only contain letters';
    }

    return null;
  }

  // Validate CNIC (Pakistan format)
  static String? validateCNIC(String? cnic) {
    if (cnic == null || cnic.isEmpty) {
      return 'CNIC is required';
    }

    final cnicRegex = RegExp(r'^[0-9]{5}-[0-9]{7}-[0-9]$');
    if (!cnicRegex.hasMatch(cnic)) {
      return 'Enter valid CNIC (xxxxx-xxxxxxx-x)';
    }

    return null;
  }
}

// Usage Example:
// String? error = ValidatorHelper.validateEmail('test@gmail.com'); // null (valid)
// String? error2 = ValidatorHelper.validateEmail('invalid'); // "Enter a valid email"
