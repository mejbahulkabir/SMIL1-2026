class Utility{
  String filterString(String input) {
    return input.replaceAll(RegExp(r'[^a-zA-Z0-9]'), '').toLowerCase();
  }

}