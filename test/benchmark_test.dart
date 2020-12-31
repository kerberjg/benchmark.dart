// import 'package:flutter_test/flutter_test.dart';

// import 'package:benchmark/benchmark.dart' as benchmark;

import 'package:benchmark/benchmark.dart';

void main() {
  setUp(() {
    print('setUp 1');
  });

  tearDown(() {
    print('tearDown 1');
  });

  setUpAll(() {
    print('setUpAll 1');
  });

  tearDownAll(() {
    print('tearDownAll 1');
  });

  group('a', () {
    setUp(() {
      print('setUp 2');
    });

    tearDown(() {
      print('tearDown 2');
    });

    setUpAll(() {
      print('setUpAll 2');
    });

    tearDownAll(() {
      print('tearDownAll 2');
    });

    benchmark('benchmark', () {}, iterations: 0);
  });

  report();
}

// void main() {
//   test('The setUpAll should be called in the right order', () {
//     var result = <String, int>{
//       'firstSetUpAll': 0,
//       'secondSetUpAll': 0,
//     };

//     benchmark.setUpAll(() {
//       result['firstSetUpAll']++;
//     });

//     benchmark.group('sub group', () {
//       benchmark.setUpAll(() => result['secondSetUpAll']++);

//       benchmark.benchmark('benchmark', () {}, iterations: 0);
//     });

//     benchmark.report();

//     expect(result['firstSetUpAll'], 1,
//         reason: 'The first setUpAll should be called once');
//     expect(result['secondSetUpAll'], 1,
//         reason: 'The second setUpAll should be called once');
//   });

//   test('The setUp should be called in the right order, and for each benchmark',
//       () {
//     final result = <String, int>{
//       'firstSetUp': 0,
//       'secondSetUp': 0,
//     };

//     benchmark.setUp(() => result['firstSetUp']++);

//     benchmark.group('sub group', () {
//       benchmark.setUp(() => result['secondSetUp']++);

//       benchmark.benchmark('benchmark', () {}, iterations: 0);
//     });

//     benchmark.report();

//     expect(result['firstSetUp'], 1,
//         reason: 'The first setUp should be called once');
//     expect(result['secondSetUp'], 1,
//         reason: 'The second setUp should be called once');
//   });
// }
