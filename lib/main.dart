import 'dart:ui' as ui;

import 'package:flutter/material.dart';

void main() {
  runApp(const NewMyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class NewMyApp extends StatefulWidget {
  const NewMyApp({super.key});

  @override
  State<NewMyApp> createState() => _NewMyAppState();
}

class _NewMyAppState extends State<NewMyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: NewTest(),
    );
  }
}

class _MyAppState extends State<MyApp> {
  Color targetColor = Colors.transparent;

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: Scaffold(
        appBar: AppBar(title: const Text('Flutter Demo Home Page')),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Text('Hello World'),

              NewTest(),
              SizedBox(height: 500),
              KeyboardListener(
                autofocus: true,
                focusNode: FocusNode(),
                child: Text('  fdg'),
              ),
              Semantics(
                label: 'Play button',
                child: ExcludeSemantics(child: Test()),
              ),
              AbsorbPointer(
                absorbing: false,
                child: ElevatedButton(
                  onPressed: () {
                    print("Button Pressed");
                  },
                  child: Text("Button"),
                ),
              ),
              Dismissible(
                key: ValueKey('item1'),
                onDismissed: (direction) {
                  print('Item dismissed');
                },
                child: ListTile(title: Text('Swipe me to dismiss')),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Draggable<Color>(
                    data: Colors.blue,
                    feedback: Container(
                      width: 100,
                      height: 100,
                      color: Colors.blue.withOpacity(0.5),
                    ),
                    childWhenDragging: Container(
                      width: 100,
                      height: 100,
                      color: Colors.grey,
                    ),
                    child: Container(
                      width: 100,
                      height: 100,
                      color: Colors.blue,
                    ),
                  ),
                  SizedBox(height: 50),
                  DragTarget<Color>(
                    onWillAcceptWithDetails: (color) => true,
                    onAcceptWithDetails: (color) {
                      setState(() {
                        targetColor = color as ui.Color;
                      });
                    },
                    builder: (context, candidateData, rejectedData) {
                      return Container(
                        width: 150,
                        height: 150,
                        color: candidateData.isEmpty
                            ? targetColor
                            : Colors.green,
                      );
                    },
                  ),
                ],
              ),
              SizedBox(height: 20),
              Text('ssss'),
              CustomPaint(size: Size(200, 200), painter: MyPainter()),
              InteractiveViewer(
                panEnabled: true,
                scaleEnabled: true,
                minScale: 0.5,
                maxScale: 4,
                child: Container(
                  width: 200,
                  height: 200,
                  color: Colors.amber,
                  child: Center(child: Text('Pinch to zoom')),
                ),
              ),
              SizedBox(height: 20),
              LongPressDraggable(
                feedback: Material(
                  child: Container(
                    width: 100,
                    height: 100,
                    color: Colors.blue.withOpacity(0.5),
                    child: Center(child: Text('Drag me')),
                  ),
                ),
                child: Container(
                  width: 100,
                  height: 100,
                  color: Colors.blue,
                  child: Center(child: Text('Drag me')),
                ),
              ),

              /// RawImageExample(),
              // FutureBuilder(
              //   future: getfuture(),
              //   builder: ((context, snapshot) {
              //     if (snapshot.connectionState == ConnectionState.waiting) {
              //       return CircularProgressIndicator();
              //     } else if (snapshot.hasError) {
              //       return Text('Error: ${snapshot.error}');
              //     } else if (snapshot.hasData) {
              //       List<String> data = snapshot.data!;
              //       return ListView.builder(
              //         shrinkWrap: true,
              //         physics: NeverScrollableScrollPhysics(),
              //         itemCount: data.length,
              //         itemBuilder: (context, index) {
              //           return ListTile(title: Text(data[index]));
              //         },
              //       );
              //     } else {
              //       return Text('No data');
              //     }
              //   }),
              // ),
              StreamBuilder(
                stream: countStream(5),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return CircularProgressIndicator();
                  } else if (snapshot.hasError) {
                    return Text('Error: ${snapshot.error}');
                  } else if (snapshot.hasData) {
                    return Text('Count: ${snapshot.data}');
                  } else {
                    return Text('Stream closed');
                  }
                },
              ),
              ClipRect(child: Image.network('https://picsum.photos/200/300')),
              SizedBox(height: 20),
              SizedBox(
                height: 200,
                width: 200,
                child: CarouselView(
                  scrollDirection: Axis.horizontal,
                  itemExtent: double.infinity,
                  children: List<Widget>.generate(10, (int index) {
                    return Container(
                      color: Colors.red,
                      child: Text('Item $index'),
                    );
                  }),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<List<String>> getfuture() async {
    String text = 'Hello, world!';
    return Future.delayed(Duration(seconds: 2), () {
      return [
        text,
        text,
        text,
        text,
        text,
        text,
        text,
        text,
        text,
        text,
        text,
        text,
        text,
        text,
        text,
        text,
        text,
        text,
        text,
        text,
      ];
    });
  }
}

class NewTest extends StatefulWidget {
  const NewTest({super.key});

  @override
  State<NewTest> createState() => _NewTestState();
}

class _NewTestState extends State<NewTest> {
  late int counter;
  @override
  void initState() {
    super.initState();
    counter = 0;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    print('didChangeDependencies called');
  }

  @override
  didUpdateWidget(covariant NewTest oldWidget) {
    super.didUpdateWidget(oldWidget);
    print('didUpdateWidget called');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text('Counter: $counter'),
          ElevatedButton(
            onPressed: () {
              setState(() {
                counter++;
              });
            },
            child: Text('Increment Counter'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (context) => Page2(counter)));
            },
            child: Text('Next Page'),
          ),
        ],
      ),
    );
  }
}

class Page2 extends StatefulWidget {
  Page2(this.counter, {super.key});

  int counter;

  @override
  State<Page2> createState() => _Page2State();
}

class _Page2State extends State<Page2> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    print('didChangeDependencies called 2');
  }

  @override
  didUpdateWidget(covariant Page2 oldWidget) {
    super.didUpdateWidget(oldWidget);
    print('didUpdateWidget called');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Page 2')),
      body: Column(
        children: [
          Center(child: Text('Counter: ${widget.counter}')),
          ElevatedButton(
            onPressed: () {
              setState(() {
                widget.counter++;
              });
            },
            child: Text('Increment Counter'),
          ),
        ],
      ),
    );
  }
}

class MyPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.blue
      ..style = PaintingStyle.fill;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    canvas.drawCircle(center, radius, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}

class Test extends StatelessWidget {
  const Test({super.key});
  static const List<String> _kOptions = <String>[
    'aardvark',
    'bobcat',
    'chameleon',
  ];

  @override
  Widget build(BuildContext context) {
    return Autocomplete<String>(
      optionsBuilder: (TextEditingValue textEditingValue) {
        if (textEditingValue.text == '') {
          return const Iterable<String>.empty();
        }
        return _kOptions.where((String option) {
          return option.contains(textEditingValue.text.toLowerCase());
        });
      },
      onSelected: (String selection) {
        debugPrint('You just selected $selection');
      },
    );
  }
}

Stream<int> countStream(int to) async* {
  for (int i = 1; i <= to; i++) {
    await Future.delayed(Duration(seconds: 1));
    if (i == 3) {
      //throw Exception('An error occurred at count $i');
    }
    yield i;
  }
}
