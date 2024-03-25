import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

/// Auto cancel [Timer] when dispose after set [ValueNotifie.value] to your [Timer]
ValueNotifier<Timer?> useDebounce() {
  final debounce = useState<Timer?>(null);

  useEffect(() {
    return () {
      debounce.value?.cancel();
    };
  }, []);

  return debounce;
}
