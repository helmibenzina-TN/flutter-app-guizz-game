import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:quiz_app/components/custom_drawer.dart';

class HomePage extends StatefulWidget {
  final Function? toggleTheme;
  
  const HomePage({super.key, this.toggleTheme});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  double opacity1 = 0.0;
  double opacity2 = 0.0;
  double opacity3 = 0.0;

  Offset offset1 = const Offset(0, 1);
  Offset offset2 = const Offset(0, 1);
  Offset offset3 = const Offset(0, 1);

  @override
  void initState() {
    super.initState();
    _startAnimation();
  }

  void _startAnimation() {
    Future.delayed(const Duration(milliseconds: 300), () {
      setState(() {
        opacity1 = 1.0;
        offset1 = Offset.zero;
      });
    });

    Future.delayed(const Duration(milliseconds: 600), () {
      setState(() {
        opacity2 = 1.0;
        offset2 = Offset.zero;
      });
    });

    Future.delayed(const Duration(milliseconds: 900), () {
      setState(() {
        opacity3 = 1.0;
        offset3 = Offset.zero;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const CustomDrawer(),
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Quiz App"),
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(
              Theme.of(context).brightness == Brightness.dark 
                  ? Icons.light_mode 
                  : Icons.dark_mode,
            ),
            onPressed: () {
              if (widget.toggleTheme != null) {
                widget.toggleTheme!();
              }
            },
            tooltip: 'Toggle theme',
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              AnimatedSlide(
                duration: const Duration(milliseconds: 500),
                offset: offset1,
                curve: Curves.easeOut,
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 500),
                  opacity: opacity1,
                  child: Center(
                    child: SvgPicture.asset(
                      "images/quiz.svg",
                      height: 250,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              AnimatedSlide(
                duration: const Duration(milliseconds: 500),
                offset: offset2,
                curve: Curves.easeOut,
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 500),
                  opacity: opacity2,
                  child: Text(
                    "Welcome to Quiz App!",
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              const SizedBox(height: 15),
              AnimatedSlide(
                duration: const Duration(milliseconds: 500),
                offset: offset3,
                curve: Curves.easeOut,
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 500),
                  opacity: opacity3,
                  child: Text(
                    "Test your knowledge on various topics and challenge yourself with interactive quizzes.",
                    style: Theme.of(context).textTheme.bodyLarge,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
