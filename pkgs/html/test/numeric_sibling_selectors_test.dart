// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:html/dom.dart';
import 'package:html/parser.dart';
import 'package:test/test.dart';

void main() {
  late DocumentFragment root;
  setUp(() {
    root = parseFragment('<main>text<!-- ignored -->'
        '<p id="p1"></p>\n<span id="s1"></span>'
        '<p id="p2"></p><!-- ignored -->'
        '<span id="s2"></span><p id="p3"></p></main>');
  });

  final cases = <String, List<String>>{
    'p:nth-last-child(1)': ['p3'],
    'span:nth-last-child(2)': ['s2'],
    'p:nth-last-child(3)': ['p2'],
    'p:nth-of-type(1)': ['p1'],
    'p:nth-of-type(2)': ['p2'],
    'span:nth-of-type(2)': ['s2'],
    'p:nth-last-of-type(1)': ['p3'],
    'p:nth-last-of-type(2)': ['p2'],
    'span:nth-last-of-type(2)': ['s1'],
    'p:nth-child(3)': ['p2'],
    'p:nth-last-child(0)': [],
    'p:nth-of-type(4)': [],
    'p:nth-last-of-type(4)': [],
  };
  for (final entry in cases.entries) {
    test(entry.key, () {
      expect(root.querySelectorAll(entry.key).map((e) => e.id), entry.value);
      expect(root.querySelector(entry.key)?.id,
          entry.value.isEmpty ? isNull : entry.value.first);
    });
  }

  test('document fragments are valid parents', () {
    final fragment = parseFragment('<p id="a"></p><p id="b"></p>');
    expect(fragment.querySelector('p:nth-last-child(1)')?.id, 'b');
  });

  test('of-type compares namespace as well as local name', () {
    final parent = Element.tag('div');
    parent.append(Element.tag('a')..id = 'html');
    parent.append(Element.html('<svg><a id="svg"></a></svg>').children.single);
    expect(parent.querySelectorAll('a:nth-of-type(1)').map((e) => e.id),
        ['html', 'svg']);
  });
}
