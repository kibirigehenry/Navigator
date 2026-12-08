import 'package:flutter/material.dart';

import './quiz.dart';
import './result.dart';

void main() => runApp(AppTeacher());

class AppTeacher extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _AppTeacherState();
  }
}

class _AppTeacherState extends State<AppTeacher> {
  final _questions = const [
    // amap is a  collection of key value pairs
    // {'key':'value'}
    {
      'questionText': 'What\'s your favourite Color?',
      'answers': [
        {'text': 'Black', 'score': 10},
        {'text': 'Red', 'score': 5},
        {'text': 'Green', 'score': 3},
        {'text': 'White', 'score': 1},
      ],
    },

    {
      'questionText': 'What\'s your favourite animal?',
      'answers': [
        {'text': 'Rabbit', 'score': 3},
        {'text': 'Snake', 'score': 11},
        {'text': 'Elephant', 'score': 5},
        {'text': 'Lion', 'score': 9},
      ],
    },

    {
      'questionText': 'What\'s your favourite instructor?',
      'answers': [
        {'text': 'Henry', 'score': 1},
        {'text': 'Max', 'score': 2},
        {'text': 'Bro Code', 'score': 5},
        {'text': 'Codecs', 'score': 20},
      ],
    },
  ]; //is a list string they start with square brackets in flutter

  var _questionIndex = 0;
  var _totalScore = 0;

  void _resetQuiz() {
    setState(() {
      _questionIndex = 0;
      _totalScore = 0;
    });
  }

  void _answer(int score) {
    _totalScore += score;
    if (_questionIndex < _questions.length) {
      print('We have more questions');
    }
    setState(() {
      _questionIndex = _questionIndex + 1;
      print(_questionIndex);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("Quiz App"),
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
        body: _questionIndex < _questions.length
            ? Quiz(
                questions: _questions,
                answerQuestion: _answer,
                questionIndex: _questionIndex,
              )
            : Result(_totalScore, _resetQuiz),
      ),
    );
  }
}
