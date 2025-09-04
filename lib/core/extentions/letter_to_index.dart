extension LetterToIndex on String {
  int toIndex() {
    switch (this) {
      case 'a':
        return 0;
      case 'b':
        return 1;
      case 'c':
        return 2;
      case 'd':
        return 3;
      default:
        return 0;
    }
  }
}

extension IndexToLetter on int {
  String toLetter() {
    switch (this) {
      case 0:
        return 'a';
      case 1:
        return 'b';
      case 2:
        return 'c';
      case 3:
        return 'd';
      default:
        return toString();
    }
  }
}
