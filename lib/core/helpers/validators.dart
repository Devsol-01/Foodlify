import 'package:email_validator/email_validator.dart';
import 'package:foodlify/core/helpers/utils.dart';

mixin Validators {
  String? validateEmail(String? email) {
    if (email == null || email.isEmpty) {
      return "Email address is required";
    }

    if (!(EmailValidator.validate(email))) {
      return "Invalid Email Address";
    }
    return null;
  }

  // Validate Name
  String? validateName(String? name) {
    if (name!.length < 2) {
      return "Name too short";
    }
    return null;
  }

  String? validateEmptyField(String? value) {
    if (value!.isEmpty) {
      return "Please enter some text";
    }
    return null;
  }

  String? validateEmptyPassword(String? value) {
    if (value!.isEmpty) {
      return "Password is Required";
    }
    return null;
  }

  // Updated validator function
  String? validateAmount(String? value) {
    if (value == null || value.isEmpty) {
      return 'Amount cannot be empty';
    }

    try {
      // Parse the formatted string (removing commas)
      final amount = DNumberInputFormatter.parse(value);
      if (amount < 300) {
        return 'Amount should be greater than or equal to 300';
      }
    } catch (e) {
      return 'Please enter a valid amount';
    }

    return null;
  }

  String? validatePhoneField(String? value) {
    if (value == null || value.isEmpty) {
      return 'Phone number is required';
    }
    if (value.length != 10 && value.length != 11) {
      return 'Phone number must be 10 or 11 digits';
    }
    return null;
  }

  String formatPhoneNumber(String phoneNumber) {
    if (phoneNumber.length == 11) {
      return phoneNumber.substring(1);
    }
    return phoneNumber;
  }

  String? validatePassword(String? password) {
    if (password == null || password.isEmpty) {
      return "Please enter a password";
    }

    // Password should be at least 8 characters long
    if (password.length < 8) {
      return "Password must be at least 8 characters long";
    }

    // Password should contain at least one uppercase letter, one lowercase letter, one number, and one special character
    final RegExp passwordRegex = RegExp(
      r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[!@#\$&*~]).{8,}$',
    );
    if (!passwordRegex.hasMatch(password)) {
      return "Password should contain at least one uppercase letter, one lowercase letter, one number, and one special character";
    }

    return null;
  }

  String? comparePassword(String? password, String? confirmPassword) {
    if (confirmPassword == null || confirmPassword.isEmpty) {
      return "Please enter a password";
    }

    // Password should be at least 8 characters long
    if (confirmPassword.length < 8) {
      return "Password must be at least 8 characters long";
    }

    // Password should contain at least one uppercase letter, one lowercase letter, one number, and one special character
    final RegExp passwordRegex = RegExp(
      r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[!@#\$&*~]).{8,}$',
    );
    if (!passwordRegex.hasMatch(confirmPassword)) {
      return "Password should contain at least one uppercase letter, one lowercase letter, one number, and one special character";
    }

    if (password != confirmPassword) {
      return "Passwords do not match";
    }
    return null;
  }
}
