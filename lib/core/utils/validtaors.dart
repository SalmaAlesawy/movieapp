class AppValidators{
  static String? validateName(String? value){
    if(value==null||value.trim().isEmpty){
      return "Enter your Name";
    }
    if(value.trim().length<3){
      return "Name must be at least 3 characters";
    }
    return null;
  }
  static String? validateEmail(String? value){
    if(value==null||value.trim().isEmpty){
      return "Enter your email";
    }
    final emailRegex = RegExp(
      r'^[\w-]+@([\w-]+\.)+[\w-]{2,4}$',
    );
    if(!emailRegex.hasMatch(value.trim())){
      return "enter a valid email";
    }
    return null;
  }
  static String? validatePassword(String? value){
    if(value==null||value.isEmpty){
      return "Enter a Password";
    }
    if(value.length<8){
      return "Password must be at least 8 characters";
    }
    final passwordRegex = RegExp(
      r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&]).{8,}$',
    );

    if (!passwordRegex.hasMatch(value)) {
      return 'Password must contain upper, lower, number and special character';
    }
    return null;
  }
  static String? validateConfirmPassword(String? value,String password){
    if(value==null||value.isEmpty){
      return "Confirm password is required";
    }
    if(value!=password){
      return "Passwords do not match";
    }
    return null;
  }
  static String? validatePhone(String? value){
    if(value==null||value.trim().isEmpty){
      return "Enter your phone";
    }
    final phoneRegex = RegExp(r'^01[0125][0-9]{8}$');
    if(!phoneRegex.hasMatch(value.trim())){
      return "Enter a valid Egyptian phone number";
    }
    return null;
  }
}