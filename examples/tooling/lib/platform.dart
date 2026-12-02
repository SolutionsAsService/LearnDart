// Pick one implementation at compile time, based on which core libraries exist.
export 'platform/stub.dart'
    if (dart.library.io) 'platform/native.dart'
    if (dart.library.js_interop) 'platform/web.dart';
