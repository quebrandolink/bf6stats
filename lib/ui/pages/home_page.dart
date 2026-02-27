import 'package:flutter/material.dart';

import 'search_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const AssetImage('assets/images/bg.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.sports_esports, size: 80, color: Colors.red[300]),
              const SizedBox(height: 20),
              const Text(
                'BATTLEFIELD 6 Stats',
                style: TextStyle(
                  fontSize: 80,
                  height: .8,
                  fontFamily: 'bfDiplay',
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Text(
                ' (Para LimaM13 e Morpheus98 do STPR por seu General)',
                style: TextStyle(
                  height: .9,
                  fontSize: 15,
                  fontFamily: 'bfsub',
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 30),
              const Text(
                'Confira suas estatísticas no Battlefield 6',
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.white70,
                  fontFamily: 'bf',
                  shadows: [Shadow(color: Colors.black, offset: Offset(1, 1))],
                ),
              ),
              const SizedBox(height: 30),
              SizedBox(
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SearchPage(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.search),
                  label: const Text('Procurar Jogador'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
