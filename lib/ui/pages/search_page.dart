import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../view_models/stats_viewmodel.dart';
import 'stats_page.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final _formKey = GlobalKey<FormState>();
  final _gamertagController = TextEditingController();
  final focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    focusNode.requestFocus();
  }

  @override
  void dispose() {
    _gamertagController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Procurar Jogador'),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Consumer<StatsViewModel>(
              builder: (context, viewModel, child) {
                return Column(
                  children: [
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: _gamertagController,
                      focusNode: focusNode,
                      decoration: const InputDecoration(
                        labelText: 'Gamertag',
                        hintText: 'Digite a gamertag do jogador',
                        prefixIcon: Icon(Icons.person),
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Digite a tag do jogador';
                        }
                        return null;
                      },
                      onFieldSubmitted: (value) async {
                        if (_formKey.currentState!.validate()) {
                          await viewModel.searchPlayer(
                            _gamertagController.text,
                          );
                        }
                      },
                    ),
                    const SizedBox(height: 30),
                    if (viewModel.isLoading)
                      const CircularProgressIndicator()
                    else
                      SizedBox(
                        height: 50,
                        child: ElevatedButton(
                          onPressed: viewModel.isLoading
                              ? null
                              : () async {
                                  if (_formKey.currentState!.validate()) {
                                    await viewModel.searchPlayer(
                                      _gamertagController.text,
                                    );
                                  }
                                },
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 40,
                              vertical: 15,
                            ),
                          ),
                          child: const Text(
                            'Procurar',
                            style: TextStyle(color: Colors.white, fontSize: 16),
                          ),
                        ),
                      ),
                    SizedBox(height: 20),
                    if (viewModel.error.isNotEmpty) ...[
                      const SizedBox(height: 20),
                      Text(
                        viewModel.error,
                        style: const TextStyle(color: Colors.red),
                        textAlign: TextAlign.center,
                      ),
                    ],

                    if (viewModel.players.isNotEmpty)
                      ...viewModel.players.map(
                        (player) => InkWell(
                          onTap: () async {
                            if (context.mounted) {
                              viewModel.selectedPlayers = [player];
                              await viewModel.fetchStats();
                              if (context.mounted) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => StatsPage(),
                                  ),
                                );
                              }
                            }
                          },
                          child: Card(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.zero,
                            ),
                            child: ListTile(
                              leading: const Icon(Icons.person),
                              title: Text(player.name ?? 'Desconhecido'),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Plataforma: ${player.platform}'),
                                  Row(
                                    spacing: 10,
                                    children: [
                                      Text('Player ID: ${player.personaId}'),
                                      SizedBox.square(
                                        dimension: 16,
                                        child: IconButton(
                                          padding: EdgeInsets.all(2),
                                          icon: const Icon(
                                            Icons.content_copy,
                                            size: 12,
                                          ),
                                          onPressed: () {
                                            Clipboard.setData(
                                              ClipboardData(
                                                text: player.personaId ?? '',
                                              ),
                                            );
                                            ScaffoldMessenger.of(
                                              context,
                                            ).hideCurrentSnackBar();
                                            ScaffoldMessenger.of(
                                              context,
                                            ).showSnackBar(
                                              const SnackBar(
                                                content: Text(
                                                  'Copiado para a área de trabalho',
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    spacing: 10,
                                    children: [
                                      Text('User ID: ${player.nucleusId}'),
                                      SizedBox.square(
                                        dimension: 16,
                                        child: IconButton(
                                          padding: EdgeInsets.all(2),
                                          icon: const Icon(
                                            Icons.content_copy,
                                            size: 12,
                                          ),
                                          onPressed: () {
                                            Clipboard.setData(
                                              ClipboardData(
                                                text: player.nucleusId ?? '',
                                              ),
                                            );
                                            ScaffoldMessenger.of(
                                              context,
                                            ).hideCurrentSnackBar();
                                            ScaffoldMessenger.of(
                                              context,
                                            ).showSnackBar(
                                              const SnackBar(
                                                content: Text(
                                                  'Copiado para a área de trabalho',
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
