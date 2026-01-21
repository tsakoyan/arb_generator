import 'dart:io';

import 'package:csv/csv.dart';

import 'file_parser.dart';

/// An extension of [FileParser] for files of type csv
class CSVParser extends FileParser {
  /// The delimiter to separate fields (i.e. `,` or `;`)
  final String fieldDelimiter;

  final CsvToListConverter _csvConverter = CsvToListConverter();

  CSVParser({
    required File file,
    required int startIndex,
    required this.fieldDelimiter,
  }) : super(file: file, startIndex: startIndex);

  @override
  void parseFile() {
    final everything = file.readAsStringSync();
    final allElements = _csvConverter.convert<String>(everything,
        fieldDelimiter: fieldDelimiter, eol: "\n", shouldParseNumbers: false);
    parsedContents = allElements;
  }
}
