
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'models/celular.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Assistência Técnica',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const TelaInicial(),
    );
  }
}

class TelaInicial extends StatefulWidget {
  const TelaInicial({super.key});

  @override
  State<TelaInicial> createState() => _TelaInicialState();
}

class _TelaInicialState extends State<TelaInicial> {
  List<Celular> celulares = [];
  final TextEditingController buscaController = TextEditingController();
  bool carregando = true;

  @override
  void initState() {
    super.initState();
    carregarCelulares();
  }

  @override
  void dispose() {
    buscaController.dispose();
    super.dispose();
  }

  Future<void> carregarCelulares() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final dados = prefs.getString('celulares');

      debugPrint('DADOS ENCONTRADOS: $dados');

      if (dados != null) {
        final lista = jsonDecode(dados) as List;

        celulares = lista
            .map((item) => Celular.fromMap(
                  Map<String, dynamic>.from(item),
                ))
            .toList();
      } else {
        celulares = [
          Celular(
            idCelular: 1,
            marca: 'Samsung',
            modelo: 'Galaxy A54',
            imei: '000000000000001',
            numeroSerie: 'SAM001',
            estadoConservacao: 'Bom',
          ),
          Celular(
            idCelular: 2,
            marca: 'Apple',
            modelo: 'iPhone 13',
            imei: '000000000000002',
            numeroSerie: 'APL002',
            estadoConservacao: 'Excelente',
          ),
          Celular(
            idCelular: 3,
            marca: 'Motorola',
            modelo: 'Moto G84',
            imei: '000000000000003',
            numeroSerie: 'MOT003',
            estadoConservacao: 'Regular',
          ),
          Celular(
            idCelular: 4,
            marca: 'Xiaomi',
            modelo: 'Redmi Note 12',
            imei: '000000000000004',
            numeroSerie: 'XIA004',
            estadoConservacao: 'Bom',
          ),
          Celular(
            idCelular: 5,
            marca: 'Samsung',
            modelo: 'Galaxy S23',
            imei: '000000000000005',
            numeroSerie: 'SAM005',
            estadoConservacao: 'Excelente',
          ),
        ];

        await salvarCelulares();
      }

      if (mounted) {
        setState(() {
          carregando = false;
        });
      }
    } catch (erro) {
      debugPrint('ERRO AO CARREGAR: $erro');

      if (mounted) {
        setState(() {
          carregando = false;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Erro ao carregar os celulares.'),
          ),
        );
      }
    }
  }

  Future<void> salvarCelulares() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      final dados = celulares
          .map((celular) => celular.toMap())
          .toList();

      final json = jsonEncode(dados);

      final resultado = await prefs.setString('celulares', json);

      debugPrint('SALVAMENTO: $resultado');
      debugPrint('DADOS SALVOS: ${prefs.getString('celulares')}');
    } catch (erro) {
      debugPrint('ERRO AO SALVAR: $erro');
    }
  }

  List<Celular> get celularesFiltrados {
    final busca = buscaController.text.toLowerCase();

    return celulares.where((celular) {
      return celular.marca.toLowerCase().contains(busca) ||
          celular.modelo.toLowerCase().contains(busca);
    }).toList();
  }

  Future<void> abrirFormulario({Celular? celular}) async {
    final resultado = await Navigator.push<Celular>(
      context,
      MaterialPageRoute(
        builder: (_) => TelaFormulario(celular: celular),
      ),
    );

    if (resultado == null) return;

    setState(() {
      final indice = celulares.indexWhere(
        (item) => item.idCelular == resultado.idCelular,
      );

      if (indice >= 0) {
        celulares[indice] = resultado;
      } else {
        celulares.add(resultado);
      }
    });

    await salvarCelulares();
  }

  Future<void> excluirCelular(Celular celular) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Excluir celular?'),
        content: Text(
          'Deseja remover ${celular.marca} ${celular.modelo}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Excluir'),
          ),
        ],
      ),
    );

    if (confirmar == true) {
      setState(() {
        celulares.removeWhere(
          (item) => item.idCelular == celular.idCelular,
        );
      });

      await salvarCelulares();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (carregando) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    final lista = celularesFiltrados;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Assistência Técnica de Celulares'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => abrirFormulario(),
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: buscaController,
              onChanged: (_) => setState(() {}),
              decoration: const InputDecoration(
                labelText: 'Buscar celular',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Total de celulares: ${celulares.length}',
              ),
            ),
          ),
          Expanded(
            child: lista.isEmpty
                ? const Center(
                    child: Text('Nenhum celular encontrado.'),
                  )
                : ListView.builder(
                    itemCount: lista.length,
                    itemBuilder: (context, index) {
                      final celular = lista[index];

                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        child: ListTile(
                          leading: const Icon(Icons.phone_android),
                          title: Text(
                            '${celular.marca} ${celular.modelo}',
                          ),
                          subtitle: Text(
                            'IMEI: ${celular.imei}\n'
                            'Estado: ${celular.estadoConservacao}',
                          ),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    TelaDetalhes(celular: celular),
                              ),
                            );
                          },
                          trailing: PopupMenuButton<String>(
                            onSelected: (opcao) {
                              if (opcao == 'editar') {
                                abrirFormulario(celular: celular);
                              } else if (opcao == 'excluir') {
                                excluirCelular(celular);
                              }
                            },
                            itemBuilder: (_) => const [
                              PopupMenuItem(
                                value: 'editar',
                                child: Text('Editar'),
                              ),
                              PopupMenuItem(
                                value: 'excluir',
                                child: Text('Excluir'),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class TelaFormulario extends StatefulWidget {
  final Celular? celular;

  const TelaFormulario({super.key, this.celular});

  @override
  State<TelaFormulario> createState() => _TelaFormularioState();
}

class _TelaFormularioState extends State<TelaFormulario> {
  final formKey = GlobalKey<FormState>();

  late final TextEditingController marcaController;
  late final TextEditingController modeloController;
  late final TextEditingController imeiController;
  late final TextEditingController serieController;

  String estado = 'Bom';

  @override
  void initState() {
    super.initState();

    final celular = widget.celular;

    marcaController = TextEditingController(
      text: celular?.marca ?? '',
    );

    modeloController = TextEditingController(
      text: celular?.modelo ?? '',
    );

    imeiController = TextEditingController(
      text: celular?.imei ?? '',
    );

    serieController = TextEditingController(
      text: celular?.numeroSerie ?? '',
    );

    estado = celular?.estadoConservacao ?? 'Bom';
  }

  @override
  void dispose() {
    marcaController.dispose();
    modeloController.dispose();
    imeiController.dispose();
    serieController.dispose();
    super.dispose();
  }

  void salvar() {
    if (!formKey.currentState!.validate()) return;

    final celular = Celular(
      idCelular: widget.celular?.idCelular ??
          DateTime.now().microsecondsSinceEpoch,
      marca: marcaController.text.trim(),
      modelo: modeloController.text.trim(),
      imei: imeiController.text.trim(),
      numeroSerie: serieController.text.trim(),
      estadoConservacao: estado,
    );

    Navigator.pop(context, celular);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.celular == null
              ? 'Cadastrar celular'
              : 'Editar celular',
        ),
      ),
      body: Form(
        key: formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            campo(marcaController, 'Marca'),
            campo(modeloController, 'Modelo'),
            campo(imeiController, 'IMEI'),
            campo(serieController, 'Número de série'),
            DropdownButtonFormField<String>(
              value: estado,
              decoration: const InputDecoration(
                labelText: 'Estado de conservação',
              ),
              items: ['Excelente', 'Bom', 'Regular', 'Ruim']
                  .map(
                    (item) => DropdownMenuItem(
                      value: item,
                      child: Text(item),
                    ),
                  )
                  .toList(),
              onChanged: (valor) {
                if (valor != null) {
                  setState(() {
                    estado = valor;
                  });
                }
              },
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: salvar,
              child: const Text('Salvar celular'),
            ),
          ],
        ),
      ),
    );
  }

  Widget campo(
    TextEditingController controller,
    String titulo,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: titulo,
          border: const OutlineInputBorder(),
        ),
        validator: (valor) {
          if (valor == null || valor.trim().isEmpty) {
            return 'Preencha este campo';
          }

          return null;
        },
      ),
    );
  }
}

class TelaDetalhes extends StatelessWidget {
  final Celular celular;

  const TelaDetalhes({super.key, required this.celular});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalhes do celular'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${celular.marca} ${celular.modelo}',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 20),
            Text('ID: ${celular.idCelular}'),
            Text('IMEI: ${celular.imei}'),
            Text('Número de série: ${celular.numeroSerie}'),
            Text('Estado: ${celular.estadoConservacao}'),
          ],
        ),
      ),
    );
  }
}