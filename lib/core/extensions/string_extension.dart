extension StringExtensionRz on String {
  String get obscureEmailRz {
    //Split the email into user name and domain:
    final index = indexOf('@');
    var userName = substring( 0, index );
    var emailDomain = substring( index +1 );

    //Obscure the user name and display only the first and last character:
    var userNameObscure = '${userName[0]}****${userName[userName.length - 1]}';

    return '$userNameObscure@$emailDomain';
  }
}