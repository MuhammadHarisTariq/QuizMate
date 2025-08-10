

import 'package:flutter/material.dart';
import 'package:quiz_app/home_screen.dart';

class QuizPage extends StatefulWidget {
  final String topic;
  const QuizPage({super.key, required this.topic});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  List<Map<String, dynamic>> allQuestions = [
    {
      'section': 'Physics',
      'question': 'What is the unit of Force?',
      'options': ['Joule', 'Newton', 'Pascal', 'Watt'],
      'answer': 'Newton',
    },
    {
      'section': 'Physics',
      'question': 'Speed is equal to?',
      'options': [
        'Distance × Time',
        'Distance / Time',
        'Time / Distance',
        'Velocity × Time',
      ],
      'answer': 'Distance / Time',
    },
    {
      'section': 'Physics',
      'question': 'The rate of change of velocity is called?',
      'options': ['Speed', 'Displacement', 'Acceleration', 'Force'],
      'answer': 'Acceleration',
    },
    {
      'section': 'Physics',
      'question':
          'Which law states "Every action has an equal and opposite reaction"?',
      'options': ['First Law', 'Second Law', 'Third Law', 'Law of Inertia'],
      'answer': 'Third Law',
    },
    {
      'section': 'Physics',
      'question': 'What is the SI unit of Power?',
      'options': ['Joule', 'Watt', 'Newton', 'Pascal'],
      'answer': 'Watt',
    },
    {
      'section': 'Physics',
      'question': 'Which instrument measures current?',
      'options': ['Voltmeter', 'Barometer', 'Ammeter', 'Galvanometer'],
      'answer': 'Ammeter',
    },
    {
      'section': 'Physics',
      'question': 'Light travels fastest in?',
      'options': ['Water', 'Air', 'Vacuum', 'Glass'],
      'answer': 'Vacuum',
    },
    {
      'section': 'Physics',
      'question': 'The bending of light is called?',
      'options': ['Reflection', 'Refraction', 'Diffraction', 'Interference'],
      'answer': 'Refraction',
    },
    {
      'section': 'Physics',
      'question': 'Which device converts sound into electric signals?',
      'options': ['Speaker', 'Microscope', 'Microphone', 'Transformer'],
      'answer': 'Microphone',
    },
    {
      'section': 'Physics',
      'question': 'What is the acceleration due to gravity on Earth?',
      'options': ['9.8 m/s²', '8.9 m/s²', '10.2 m/s²', '7.5 m/s²'],
      'answer': '9.8 m/s²',
    },
    {
      'section': 'Chemistry',
      'question': 'H2O is the chemical formula of?',
      'options': ['Oxygen', 'Hydrogen', 'Water', 'Salt'],
      'answer': 'Water',
    },
    {
  'section': 'Chemistry',
  'question': 'What is the chemical symbol for gold?',
  'options': ['Au', 'Ag', 'Fe', 'Cu'],
  'answer': 'Au',
},
    {
      'section': 'Chemistry',
      'question': 'Atomic number of Oxygen is?',
      'options': ['6', '7', '8', '10'],
      'answer': '8',
    },
    {
      'section': 'Chemistry',
      'question': 'NaCl is commonly known as?',
      'options': ['Baking Soda', 'Salt', 'Chalk', 'Bleach'],
      'answer': 'Salt',
    },
    {
      'section': 'Chemistry',
      'question': 'pH value of neutral substance is?',
      'options': ['0', '7', '14', '1'],
      'answer': '7',
    },
    {
      'section': 'Chemistry',
      'question': 'Which gas is used for welding?',
      'options': ['Oxygen', 'Nitrogen', 'Acetylene', 'Chlorine'],
      'answer': 'Acetylene',
    },
    {
      'section': 'Chemistry',
      'question': 'Which acid is found in lemon?',
      'options': [
        'Hydrochloric Acid',
        'Sulphuric Acid',
        'Nitric Acid',
        'Citric Acid',
      ],
      'answer': 'Citric Acid',
    },
    {
      'section': 'Chemistry',
      'question': 'What is the chemical symbol of gold?',
      'options': ['Au', 'Ag', 'Gd', 'Go'],
      'answer': 'Au',
    },
    {
      'section': 'Chemistry',
      'question': 'The smallest particle of an element is?',
      'options': ['Molecule', 'Electron', 'Atom', 'Proton'],
      'answer': 'Atom',
    },
    {
      'section': 'Chemistry',
      'question': 'Which element is a noble gas?',
      'options': ['Nitrogen', 'Chlorine', 'Neon', 'Hydrogen'],
      'answer': 'Neon',
    },
    
    {
      'section': 'Mathematics',
      'question': 'What is 12 x 12?',
      'options': ['124', '142', '144', '132'],
      'answer': '144',
    },
    {
      'section': 'Mathematics',
      'question': 'What is the value of π (pi) approximately?',
      'options': ['2.14', '3.14', '4.14', '5.14'],
      'answer': '3.14',
    },
    {
      'section': 'Mathematics',
      'question': 'Solve: 5 + (3 × 2) = ?',
      'options': ['11', '16', '10', '9'],
      'answer': '11',
    },
    {
      'section': 'Mathematics',
      'question': 'Which number is a prime number?',
      'options': ['9', '15', '13', '21'],
      'answer': '13',
    },
    {
      'section': 'Mathematics',
      'question': 'What is 15% of 200?',
      'options': ['30', '25', '40', '35'],
      'answer': '30',
    },
    {
      'section': 'Mathematics',
      'question': 'Square root of 81 is?',
      'options': ['7', '8', '9', '10'],
      'answer': '9',
    },
    {
      'section': 'Mathematics',
      'question': 'What is 2² + 3²?',
      'options': ['13', '14', '11', '12'],
      'answer': '13',
    },
    {
      'section': 'Mathematics',
      'question': 'What is the area of a rectangle (4×5)?',
      'options': ['9', '20', '10', '25'],
      'answer': '20',
    },
    {
      'section': 'Mathematics',
      'question': 'Which shape has 4 equal sides and 4 right angles?',
      'options': ['Rectangle', 'Square', 'Triangle', 'Rhombus'],
      'answer': 'Square',
    },
    {
      'section': 'Mathematics',
      'question': 'What is 100 divided by 25?',
      'options': ['2', '3', '4', '5'],
      'answer': '4',
    },
    {
      'section': 'GK',
      'question': 'Capital of Pakistan?',
      'options': ['Karachi', 'Lahore', 'Islamabad', 'Multan'],
      'answer': 'Islamabad',
    },
    {
      'section': 'GK',
      'question': 'Who is the founder of Pakistan?',
      'options': [
        'Allama Iqbal',
        'Liaquat Ali Khan',
        'Quaid-e-Azam',
        'Benazir Bhutto',
      ],
      'answer': 'Quaid-e-Azam',
    },
    {
      'section': 'GK',
      'question': 'Largest continent by area?',
      'options': ['Africa', 'Europe', 'Asia', 'Australia'],
      'answer': 'Asia',
    },
    {
      'section': 'GK',
      'question': 'Which is the tallest mountain?',
      'options': ['K2', 'Karakoram', 'Mount Everest', 'Nanga Parbat'],
      'answer': 'Mount Everest',
    },
    {
      'section': 'GK',
      'question': 'Currency of Japan?',
      'options': ['Yen', 'Won', 'Euro', 'Dollar'],
      'answer': 'Yen',
    },
    {
      'section': 'GK',
      'question': 'Which planet is closest to the sun?',
      'options': ['Earth', 'Venus', 'Mars', 'Mercury'],
      'answer': 'Mercury',
    },
    {
      'section': 'GK',
      'question': 'The first man on the moon?',
      'options': [
        'Buzz Aldrin',
        'Yuri Gagarin',
        'Neil Armstrong',
        'John Glenn',
      ],
      'answer': 'Neil Armstrong',
    },
    {
      'section': 'GK',
      'question': 'Which language is used in computer programming?',
      'options': ['HTML', 'Python', 'Java', 'All of the above'],
      'answer': 'All of the above',
    },
    {
      'section': 'GK',
      'question': 'National animal of Pakistan?',
      'options': ['Lion', 'Markhor', 'Tiger', 'Goat'],
      'answer': 'Markhor',
    },
    {
      'section': 'GK',
      'question': 'Which country gifted the Statue of Liberty to USA?',
      'options': ['France', 'UK', 'Germany', 'Spain'],
      'answer': 'France',
    },
  ];

  List<String?> userAnswers = [];

  @override
  void initState() {
    super.initState();

    userAnswers = List.filled(allQuestions.length, null);
  }

  int questionIndex = 0;
  int score = 0;
  String? selectedAnswer;

  int currentQuestionIndex = 0;

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> questions = allQuestions
        .where((q) => q['section'] == widget.topic)
        .toList();

    if (questionIndex >= questions.length) {
  return Scaffold(
    appBar: AppBar(
      title: Text("${widget.topic} Quiz",style: TextStyle(fontWeight: FontWeight.w600,color: Colors.white),),
      backgroundColor: Color.fromARGB(
                                  255,
                                  61,
                                  123,
                                  189,
                                ),
    ),
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            backgroundColor: Color.fromARGB(
                                  255,
                                  61,
                                  123,
                                  189,
                                ),
            radius: 150,
            child: Text(
              "Quiz Completed!\nYour Score: $score/${questions.length}",
              style: TextStyle(fontSize: 24, color: Colors.white),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: 30),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Color.fromARGB(
                                  255,
                                  61,
                                  123,
                                  189,
                                ),
            ),
            onPressed: () {
              setState(() {
                
                questionIndex = 0;
                score = 0;
                selectedAnswer = null;
                userAnswers = List.filled(questions.length, null);
              });
            },
            child: Text(
              "Try Again",
              style: TextStyle(color: Colors.white),
            ),
          ),
          SizedBox(height: 15),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Color.fromARGB(
                                  255,
                                  61,
                                  123,
                                  189,
                                ),
            ),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => home_screen()),
              );
            },
            child: Text(
              "Back to Home",
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    ),
  );
}


    var current = questions[questionIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text("${widget.topic} Quiz",style: TextStyle(fontWeight: FontWeight.w600,color: Colors.white),),
        backgroundColor:Color.fromARGB(
                                  255,
                                  61,
                                  123,
                                  189,
                                ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              "${questionIndex + 1}. ${current['question']}",
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                fontFamily: 'font1',
              ),
            ),

            const SizedBox(height: 20),
            ...current['options'].map<Widget>((option) {
              return RadioListTile(
                title: Text(option, style: TextStyle(fontFamily: 'text1')),
                value: option,
                groupValue: selectedAnswer,
                onChanged: (value) {
                  setState(() {
                    selectedAnswer = value.toString();
                  });
                },
              );
            }),
            const SizedBox(height: 20),
            Row(
              children: [
                SizedBox(width: 155),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(
                                  255,
                                  61,
                                  123,
                                  189,
                                ),
                  ),
                  onPressed: () {
                    if (questionIndex > 0) {
                      
                      userAnswers[questionIndex] = selectedAnswer;

                      setState(() {
                        questionIndex--;
                        selectedAnswer =
                            userAnswers[questionIndex]; 
                      });
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            "You are already on the first question.",
                            style: TextStyle(fontFamily: 'font1'),
                          ),
                          duration: Duration(seconds: 2),
                          behavior: SnackBarBehavior.floating,
                          backgroundColor: Colors.redAccent,
                        ),
                      );
                    }
                  },
                  child: const Text(
                    "Previous",
                    style: TextStyle(color: Colors.white),
                  ),
                ),

                SizedBox(width: 10),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(
                                  255,
                                  61,
                                  123,
                                  189,
                                ),
                  ),
                  onPressed: () {
                    if (selectedAnswer == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            "Please select an answer before proceeding.",
                            style: TextStyle(fontFamily: 'font1'),
                          ),
                          duration: Duration(seconds: 2),
                          behavior: SnackBarBehavior.floating,
                          backgroundColor: Colors.redAccent,
                        ),
                      );
                      return;
                    }

                    
                    userAnswers[questionIndex] = selectedAnswer;

                    if (selectedAnswer == questions[questionIndex]['answer']) {
                      score++;
                    }

                    setState(() {
                      questionIndex++;
                      
                      if (questionIndex < questions.length) {
                        selectedAnswer = userAnswers[questionIndex];
                      } else {
                        
                        selectedAnswer = null;
                      }
                    });
                  },
                  child: const Text(
                    "Next",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
            SizedBox(height: 300),
            SizedBox(
              width: 400,

              height: 40,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(
                                  255,
                                  61,
                                  123,
                                  189,
                                ),
                  shape: RoundedRectangleBorder(),
                ),
                onPressed: () {
                  setState(() {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => home_screen()),
                    );
                  });
                },
                child: Text(
                  "Back to Home",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
