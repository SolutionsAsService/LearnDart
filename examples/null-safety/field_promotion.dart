// Fields promote only when they are private and final.
class Box {
  Box(this._label, this.note);
  final String? _label; // private final: promotes
  final String? note; // public: does not promote

  int labelLength() {
    if (_label != null) {
      return _label.length;
    }
    return 0;
  }

  int noteLength() {
    // `note` is public, so copy it to a local variable to promote it.
    final note = this.note;
    if (note != null) {
      return note.length;
    }
    return 0;
  }
}

void main() {
  final a = Box('hello', 'hi');
  final b = Box(null, null);
  print('${a.labelLength()} ${a.noteLength()}');
  print('${b.labelLength()} ${b.noteLength()}');
}
