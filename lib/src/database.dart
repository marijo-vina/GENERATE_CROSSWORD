import 'package:drift/drift.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:drift/native.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'database.g.dart';

class Palabras extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get palabra => text()();
}

@riverpod
AppDatabase appDatabase(Ref ref) {
  return AppDatabase();
}

@DriftDatabase(tables: [Palabras])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  Future<List<String>> getTodasLasPalabras() async {
    final palabras = await select(this.palabras).get();
    return palabras.map((p) => p.palabra).toList();
  }

  Future<void> actualizarPalabras(List<String> nuevasPalabras) {
    return transaction(() async {
      await delete(palabras).go();
      final listaParaInsertar = nuevasPalabras.map(
        (p) => PalabrasCompanion.insert(palabra: p),
      );
      await batch((batch) {
        batch.insertAll(palabras, listaParaInsertar);
      });
    });
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'db.sqlite'));
    return NativeDatabase(file);
  });
}
