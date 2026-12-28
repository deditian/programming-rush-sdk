import 'dart:ffi' as ffi;
import 'dart:io' show Platform;
import 'package:ffi/ffi.dart';

typedef _HelloNative = ffi.Pointer<Utf8> Function(ffi.Pointer<Utf8>);
typedef _HelloDart = ffi.Pointer<Utf8> Function(ffi.Pointer<Utf8>);

class Go4Architecture {
  final ffi.DynamicLibrary _lib;
  late final _HelloDart _hello;

  Go4Architecture._(this._lib) {
    _hello = _lib.lookupFunction<_HelloNative, _HelloDart>('go4_helloworld');
  }

  factory Go4Architecture.open() {
    final name = Platform.isWindows
        ? 'go4_architecture.dll'
        : Platform.isMacOS
            ? 'libgo4_architecture.dylib'
            : 'libgo4_architecture.so';
    return Go4Architecture._(ffi.DynamicLibrary.open(name));
  }

  String helloworld(String print) {
    final ptr = print.toNativeUtf8();
    final res = _hello(ptr).toDartString();
    malloc.free(ptr);
    return res;
  }
}
