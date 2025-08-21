extension DateExtension on String {
  String get formattedDateTime {
    if (isNotEmpty) {
      try {
        DateTime dateTime = DateTime.parse(this).toLocal();
        return "${dateTime.day < 10 ? '0${dateTime.day}' : dateTime.day}.${dateTime.month < 10 ? '0${dateTime.month}' : dateTime.month}.${dateTime.year} , ${dateTime.hour < 10 ? '0${dateTime.hour}' : dateTime.hour}:${dateTime.minute < 10 ? '0${dateTime.minute}' : dateTime.minute}";
      } catch (error) {
        return '__.__.__ , __:__';
      }
    } else {
      return '__.__.__ , __:__';
    }
  }
}

