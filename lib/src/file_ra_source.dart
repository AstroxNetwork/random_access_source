import '../random_access_source.dart';
import 'file_ra_source_stub.dart'
    if (dart.library.io) 'file_ra_source_vm.dart'
    if (dart.library.js_interop) 'file_ra_source_web.dart' as impl;

typedef PlatformFile = impl.PlatformFile;
typedef PlatformRandomAccessFile = impl.PlatformRandomAccessFile;

abstract class FileRASource extends RandomAccessSource {
  static FileRASource fromRAF(PlatformRandomAccessFile raf) =>
      impl.FileRASource.fromRAF(raf);

  static Future<FileRASource> open(String path) => impl.FileRASource.open(path);

  static Future<FileRASource> load(PlatformFile file) =>
      impl.FileRASource.load(file);
}
