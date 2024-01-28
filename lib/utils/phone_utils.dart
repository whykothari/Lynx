class PhoneUtils {
  static String formatPhoneNumber(String phoneNumber) {
    String phoneDigits = phoneNumber.replaceAll(RegExp(r'\D'), '');
    if (phoneDigits.length < 10) {
      return "";
    }
    String formattedPhone =
        "+1${phoneDigits.substring(phoneDigits.length - 10)}";

    return formattedPhone;
  }
}
