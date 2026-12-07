// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:html/parser.dart';
import 'package:test/test.dart';

void main() {
  final cases = <(String, String), bool>{
    ('en', 'en'): true,
    ('en-US', 'en'): true,
    ('EN-us', 'en'): true,
    ('en-us', 'EN'): true,
    ('eng', 'en'): false,
    ('english', 'en'): false,
    ('enUS', 'en'): false,
    ('en-GB', 'en-US'): false,
    ('en-US', 'en-US'): true,
    ('en-us-x-private', 'EN-US'): true,
    ('en-us-x-private', 'en-us-x'): true,
    ('\u212A', 'k'): false,
    ('', 'en'): false,
  };
  for (final entry in cases.entries) {
    final (language, range) = entry.key;
    test(':lang($range) with lang="$language"', () {
      final root = parseFragment('<p lang="$language" id="target"></p>');
      expect(root.querySelector('p:lang($range)') != null, entry.value);
    });
  }

  test('language is inherited and an explicit language overrides it', () {
    final root = parseFragment('<div lang="EN-us">'
        '<p id="inherited"></p><p id="other" lang="eng"></p>'
        '<p id="unknown" lang=""></p></div>');
    expect(root.querySelectorAll('p:lang(en)').map((e) => e.id), ['inherited']);
  });

  test('elements without a known language do not match', () {
    expect(parseFragment('<p></p>').querySelector('p:lang(en)'), isNull);
  });
}
