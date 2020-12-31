part of benchmark;

class GroupEntry {
  final String name;

  final GroupEntry _parent;

  final List<GroupEntry> _groups = [];

  final List<BenchmarkRunner> _benchmarks = [];

  final List<void Function()> _setUps = [];
  final List<void Function()> _setUpEachs = [];
  final List<void Function()> _setUpAlls = [];

  final List<void Function()> _tearDowns = [];
  final List<void Function()> _tearDownEachs = [];
  final List<void Function()> _tearDownAlls = [];

  GroupEntry(this.name, this._parent);

  void group(String name, void Function() callback) {
    final GroupEntry zonedGroup = Zone.current[#test.group] ?? this;
    final group = GroupEntry(name, zonedGroup);
    runZoned(callback, zoneValues: {#test.group: group});
    zonedGroup._groups.add(group);
  }

  void setUp(void Function() callback) {
    final GroupEntry zonedGroup = Zone.current[#test.group] ?? this;
    zonedGroup._setUps.add(callback);
  }

  void setUpEach(void Function() callback) {
    final GroupEntry zonedGroup = Zone.current[#test.group] ?? this;
    zonedGroup._setUpEachs.add(callback);
  }

  void setUpAll(void Function() callback) {
    final GroupEntry zonedGroup = Zone.current[#test.group] ?? this;
    zonedGroup._setUpAlls.add(callback);
  }

  void tearDown(void Function() callback) {
    final GroupEntry zonedGroup = Zone.current[#test.group] ?? this;
    zonedGroup._tearDowns.add(callback);
  }

  void tearDownEach(void Function() callback) {
    final GroupEntry zonedGroup = Zone.current[#test.group] ?? this;
    zonedGroup._tearDownEachs.add(callback);
  }

  void tearDownAll(void Function() callback) {
    final GroupEntry zonedGroup = Zone.current[#test.group] ?? this;
    zonedGroup._tearDownAlls.add(callback);
  }

  void benchmark(
    String name,
    void Function() callback, {
    int iterations = 10,
  }) {
    final GroupEntry zonedGroup = Zone.current[#test.group] ?? this;
    zonedGroup._benchmarks.add(BenchmarkRunner(
      name,
      zonedGroup,
      callback,
      iterations: iterations,
    ));
  }

  void _setUpAll(GroupEntry forGroup) {
    if (forGroup._parent != null) {
      _setUpAll(forGroup._parent);
    }
    for (final setUpAll in forGroup._setUpAlls) {
      setUpAll();
    }
  }

  void _tearDownAll(GroupEntry forGroup) {
    for (final tearDownAll in forGroup._tearDownAlls) {
      tearDownAll();
    }
    if (forGroup._parent != null) {
      _tearDownAll(forGroup._parent);
    }
  }

  Map<String, dynamic> _measure() {
    // TODO: The order of setUpAll and tearDownAll is not properly done.
    final report = <String, dynamic>{};
    _setUpAll(this);
    for (final benchmark in _benchmarks) {
      report[benchmark.name] = benchmark.measure();
    }
    _tearDownAll(this);
    for (final group in _groups) {
      report[group.name] = group._measure();
    }
    return report;
  }
}
