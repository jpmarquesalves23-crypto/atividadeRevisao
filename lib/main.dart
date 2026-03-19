import 'package:flutter/material.dart';

void main() {
  runApp(const PetShopAmigoApp());
}

class PetShopAmigoApp extends StatelessWidget {
  const PetShopAmigoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PetShop Amigo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const FilaBanhoPage(),
    );
  }
}

class FilaBanhoPage extends StatefulWidget {
  const FilaBanhoPage({super.key});

  @override
  State<FilaBanhoPage> createState() => _FilaBanhoPageState();
}

class _FilaBanhoPageState extends State<FilaBanhoPage> {
  final TextEditingController _nomeController = TextEditingController();
  final List<String> _filaDeBanho = <String>[];

  void _adicionarPet() {
    final String nomePet = _nomeController.text.trim();

    if (nomePet.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Digite o nome do animal antes de adicionar à fila.'),
        ),
      );
      return;
    }

    setState(() {
      _filaDeBanho.add(nomePet);
      _nomeController.clear();
    });
  }

  void _removerPet(int index) {
    final String nomeRemovido = _filaDeBanho[index];

    setState(() {
      _filaDeBanho.removeAt(index);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$nomeRemovido foi removido da fila.')),
    );
  }

  @override
  void dispose() {
    _nomeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Fila de Banho - PetShop Amigo'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const Text(
                'Cadastre os pets na ordem de chegada para organizar a fila de banho.',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _nomeController,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _adicionarPet(),
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Nome do animal',
                  hintText: 'Ex.: Thor, Mel, Nina...',
                  prefixIcon: Icon(Icons.pets),
                ),
              ),
              const SizedBox(height: 12),
              ElevatedButton.icon(
                onPressed: _adicionarPet,
                icon: const Icon(Icons.add_circle_outline),
                label: const Text('Adicionar à fila'),
              ),
              const SizedBox(height: 24),
              Text(
                'Pets aguardando banho: ${_filaDeBanho.length}',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              Expanded(
                child: _filaDeBanho.isEmpty
                    ? const _FilaVazia()
                    : ListView.separated(
                        itemCount: _filaDeBanho.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 8),
                        itemBuilder: (BuildContext context, int index) {
                          final String pet = _filaDeBanho[index];
                          return Card(
                            child: ListTile(
                              leading: CircleAvatar(
                                child: Text('${index + 1}'),
                              ),
                              title: Text(pet),
                              subtitle: Text(
                                index == 0
                                    ? 'Próximo da fila'
                                    : '${index + 1}º da fila',
                              ),
                              trailing: IconButton(
                                tooltip: 'Remover da fila',
                                onPressed: () => _removerPet(index),
                                icon: const Icon(Icons.delete_outline),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FilaVazia extends StatelessWidget {
  const _FilaVazia();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Icon(Icons.content_cut_outlined, size: 56),
              SizedBox(height: 12),
              Text(
                'Nenhum pet na fila no momento.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 8),
              Text(
                'Adicione um animal acima para começar o atendimento.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
