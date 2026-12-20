import 'package:flutter/material.dart';

class DifficultyPicker extends StatefulWidget {
  int activeIndex = 0;
  DifficultyPicker({super.key});

  int getActiveIndex() {
    return activeIndex;
  }

  @override
  State<StatefulWidget> createState() {
    return _DifficultyPicker();
  }
}

class _DifficultyPicker extends State<DifficultyPicker> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomCard(
          text: 'Hard',
          isActive: widget.activeIndex == 0,
          onTap: () {
            setState(() {
              widget.activeIndex = 0;
            });
          },
        ),

        CustomCard(
          text: 'Medium',
          isActive: widget.activeIndex == 1,
          onTap: () {
            setState(() {
              widget.activeIndex = 1;
            });
          },
        ),

        CustomCard(
          text: 'Easy',
          isActive: widget.activeIndex == 2,
          onTap: () {
            setState(() {
              widget.activeIndex = 2;
            });
          },
        ),
      ],
    );
  }
}

class CustomCard extends StatelessWidget {
  final String text;
  final bool isActive;
  final VoidCallback onTap;

  const CustomCard({
    super.key,
    required this.text,
    required this.isActive,
    required this.onTap,
  });

  Color getColor() {
    if (isActive) {
      return Colors.white;
    }
    return Colors.black;
  }

  String getNumberOfCards() {
    switch (text.toLowerCase()) {
      case "hard":
        return "3x4";
      case 'medium':
        return "4x4";
      case 'easy':
        return "5x4";
      default:
        throw Exception(
          "Wrong difficulty assigned to an instance of CustomCard",
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.all(Radius.circular(10)),
          side: BorderSide(color: const Color.fromARGB(60, 0, 0, 0)),
        ),
        color: isActive
            ? const Color.fromARGB(255, 61, 22, 192)
            : const Color.fromARGB(255, 241, 239, 239),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: ListTile(
              leading: Image.asset(fit: .contain, "assets/images/easyGrid.png"),
              title: Text(
                text,
                style: TextStyle(fontSize: 30, color: getColor()),
              ),
              subtitle: Text(
                "${getNumberOfCards()} Cards",
                style: TextStyle(color: getColor()),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
