import 'dart:developer';

void logger(Object? message) {
  log('app_logger: {${message.toString()}}');
}

bool isNullEmpty(Object? o) {
  if (o == null) return true;
  if (o is String) return o.trim().isEmpty;
  if (o is Iterable || o is Map) return (o as dynamic).isEmpty;
  return false;
}
