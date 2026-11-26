import 'dart:io';

//This method will work as a dummy server which will provide json file path:
String fixture(String fileName) => File('test/fixtures/$fileName').readAsStringSync();