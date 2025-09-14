import 'package:flutter/material.dart';
import 'package:pamana_quezon/create_form_page.dart';
import 'package:pamana_quezon/galleries_page.dart';
import 'package:pamana_quezon/repositories_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _navigateTo(BuildContext context, Widget page) {
    Navigator.of(context).push(_createRoute(page));
  }

  Route _createRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0); // right → left
        const end = Offset.zero;
        const curve = Curves.easeInOut;

        var tween = Tween(
          begin: begin,
          end: end,
        ).chain(CurveTween(curve: curve));
        var fadeTween = Tween<double>(begin: 0.0, end: 1.0);

        return SlideTransition(
          position: animation.drive(tween),
          child: FadeTransition(
            opacity: animation.drive(fadeTween),
            child: child,
          ),
        );
      },
    );
  }

  Widget _buildCard(
    BuildContext context,
    String title,
    String description,
    Widget page,
  ) {
    return InkWell(
      onTap: () => _navigateTo(context, page),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: 100,
        width: 300,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
            bottomLeft: Radius.circular(16),
            bottomRight: Radius.circular(6),
          ),
          border: Border.all(color: Colors.grey, width: 0.5),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                'assets/icons/users.png',
                width: 60,
                height: 60,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: const TextStyle(fontSize: 14, color: Colors.black54),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        actions: [
          IconButton(
            icon: CircleAvatar(
              backgroundColor: const Color.fromARGB(255, 238, 238, 238),
              child: Image.asset(
                'assets/icons/users.png',
                height: 25,
                width: 25,
              ),
            ),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildCard(
                    context,
                    "Galleries",
                    "This is the description text that goes below the title.",
                    const GalleriesPage(),
                  ),
                  const SizedBox(height: 20),
                  _buildCard(
                    context,
                    "Repositories",
                    "Another description text for the second card.",
                    const RepositoriesPage(),
                  ),
                  const SizedBox(height: 20),
                  _buildCard(
                    context,
                    "Create Form",
                    "Yet another description text for the third card.",
                    CreateFormPage(),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 40),
            child: CircleAvatar(
              radius: 30,
              backgroundColor: const Color.fromARGB(255, 238, 238, 238),
              child: IconButton(
                icon: const Icon(Icons.add, color: Colors.black),
                onPressed: () {},
              ),
            ),
          ),
        ],
      ),
    );
  }
}
