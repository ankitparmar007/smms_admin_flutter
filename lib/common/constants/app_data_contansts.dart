String getDate({required String date}) {
  final data = DateTime.parse(date);

  return '${data.day}-${data.month}-${data.year} ( ${getAge(date: date)} Years )';
  // return "${data.day}-${getMonth(month: data.month)}-${data.year} ( ${getTimeWithAMPM(time: data)} )";
  //return "${getDayWithZero(day: data.day)}, ${getMonth(month: data.month)} ${data.year} - ${getTimeWithAMPM(time: data)}";
}

String getAgeWithGender({required String date, required String gender}) {
  return '${getAge(date: date)} Years | $gender';
  // return "${data.day}-${getMonth(month: data.month)}-${data.year} ( ${getTimeWithAMPM(time: data)} )";
  //return "${getDayWithZero(day: data.day)}, ${getMonth(month: data.month)} ${data.year} - ${getTimeWithAMPM(time: data)}";
}

String getAge({required String date}) {
  try {
    final data = DateTime.parse(date);
    final diff = DateTime.now().difference(data);
    final totalYears = diff.inDays ~/ 365;
    return totalYears.toString();
  } catch (e) {
    return '';
  }
}

String getTimeWithAMPM({required DateTime time}) {
  if (time.hour > 12) {
    final newTimeHour = time.hour - 12;
    return '${addZeroToTime(time: newTimeHour)}:${addZeroToTime(time: time.minute)} PM';
  } else if (time.hour == 12) {
    return '${addZeroToTime(time: time.hour)}:${addZeroToTime(time: time.minute)} PM';
  } else {
    return '${addZeroToTime(time: time.hour)}:${addZeroToTime(time: time.minute)} AM';
  }
}

String addZeroToTime({required int time}) {
  if (time < 10) {
    return '0$time';
  } else {
    return '$time';
  }
}

String getDayWithZero({required int day}) {
  if (day < 10) {
    return '0$day';
  } else {
    return '$day';
  }
}

String getMonth({required int month}) {
  if (month == 1) {
    return 'Jan';
  } else if (month == 2) {
    return 'Feb';
  } else if (month == 3) {
    return 'Mar';
  } else if (month == 4) {
    return 'Apr';
  } else if (month == 5) {
    return 'May';
  } else if (month == 6) {
    return 'Jun';
  } else if (month == 7) {
    return 'Jul';
  } else if (month == 8) {
    return 'Aug';
  } else if (month == 9) {
    return 'Sep';
  } else if (month == 10) {
    return 'Oct';
  } else if (month == 11) {
    return 'Nev';
  } else {
    return 'Dec';
  }
}

String fileSize(int size, [int round = 2]) {
  int divider = 1024;
  int newSize = size;

  if (newSize < divider) {
    return '$newSize B';
  }

  if (newSize < divider * divider && newSize % divider == 0) {
    return '${(newSize / divider).toStringAsFixed(0)} KB';
  }

  if (newSize < divider * divider) {
    return '${(newSize / divider).toStringAsFixed(round)} KB';
  }

  if (newSize < divider * divider * divider && newSize % divider == 0) {
    return '${(newSize / (divider * divider)).toStringAsFixed(0)} MB';
  }

  if (newSize < divider * divider * divider) {
    return '${(newSize / divider / divider).toStringAsFixed(round)} MB';
  }

  if (newSize < divider * divider * divider * divider &&
      newSize % divider == 0) {
    return '${(newSize / (divider * divider * divider)).toStringAsFixed(0)} GB';
  }

  if (newSize < divider * divider * divider * divider) {
    return '${(newSize / divider / divider / divider).toStringAsFixed(round)} GB';
  }

  if (newSize < divider * divider * divider * divider * divider &&
      newSize % divider == 0) {
    num r = newSize / divider / divider / divider / divider;
    return '${r.toStringAsFixed(0)} TB';
  }

  if (newSize < divider * divider * divider * divider * divider) {
    num r = newSize / divider / divider / divider / divider;
    return '${r.toStringAsFixed(round)} TB';
  }

  if (newSize < divider * divider * divider * divider * divider * divider &&
      newSize % divider == 0) {
    num r = newSize / divider / divider / divider / divider / divider;
    return '${r.toStringAsFixed(0)} PB';
  } else {
    num r = newSize / divider / divider / divider / divider / divider;
    return '${r.toStringAsFixed(round)} PB';
  }
}
