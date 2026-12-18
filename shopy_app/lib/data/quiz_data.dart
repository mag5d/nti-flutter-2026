import '../../models/question.dart';

class QuizData {
  static const questions = [
    Question('Which language does Flutter use?', ['Java', 'Dart', 'Kotlin', 'Swift'], 1),
    Question('Which function starts a Flutter app?', ['startApp()', 'build()', 'runApp()', 'initState()'], 2),
    Question('Which widget should you use when the screen needs to change after a button press?',
        ['StatelessWidget', 'StatefulWidget', 'Container', 'Text'], 1),
    Question('Which widget arranges children vertically?', ['Column', 'Row', 'Stack', 'Center'], 0),
    Question('Which method updates the UI in a State class?', ['refresh()', 'update()', 'rebuild()', 'setState()'], 3),
    Question('Which widget places children on top of each other?', ['Row', 'Stack', 'Column', 'Wrap'], 1),
    Question('Which file lists the project dependencies?', ['main.dart', 'build.gradle', 'pubspec.yaml', 'README.md'], 2),
    Question('Which widget adds empty space of a fixed size?', ['SizedBox', 'Expanded', 'Icon', 'Scaffold'], 0),
    Question('Which method opens a named route?', ['Navigator.pop', 'Navigator.pushNamed', 'runApp', 'setState'], 1),
    Question('Which widget shows a scrollable list?', ['Column', 'Container', 'ListView', 'Padding'], 2),
  ];
}
