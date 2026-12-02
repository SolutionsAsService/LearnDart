// -D values are fixed when the program is compiled or started.
// Try: dart run -DMODE=release compile_time_defines.dart
const mode = String.fromEnvironment('MODE', defaultValue: 'debug');
const verbose = bool.fromEnvironment('VERBOSE');
const retries = int.fromEnvironment('RETRIES', defaultValue: 3);

void main() {
  print('mode=$mode verbose=$verbose retries=$retries');
  if (mode == 'release') {
    print('release branch');
  } else {
    print('not release');
  }
}
