import 'package:flutter/material.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'services/quoteService.dart';
import 'models/quotesModel.dart';
import 'raiam/raiamSantos.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late Future<QuoteModel> _futureQuote;

  @override
  void initState() {
    super.initState();
    _futureQuote = QuoteService().fetchQuote();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kanye Rest',
      debugShowCheckedModeBanner: false,
      home: Builder(
        builder: (context) => Scaffold(
          appBar: AppBar(
            title: const Text('Kanye Rest'),
            leading: GestureDetector(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => RaiamSantosTrashTalkPage(),
                  ),
                );
              },
              child: Image.network("https://pbs.twimg.com/media/D2wRtWzWwAYEMTW.jpg"),
            ),
          ),
          body: Center(
            child: FutureBuilder<QuoteModel>(
              future: _futureQuote,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const CircularProgressIndicator();
                } else if (snapshot.hasError) {
                  return Text('Erro: ${snapshot.error}');
                } else if (snapshot.hasData) {
                  return Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Corrigido: Stack agora está dentro de um SizedBox com tamanho fixo
                        SizedBox(
                          width: 350,
                          height: 250,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              // Balão de fala como imagem de fundo
                              Image.network(
                                'https://static.vecteezy.com/system/resources/thumbnails/042/324/922/small_2x/cute-cartoon-of-a-speech-bubble-png.png',
                                fit: BoxFit.contain,
                              ),
                              // Texto da quote centralizado e ajustável dentro do balão
                              Padding(
                                // Diminui o padding superior e aumenta o inferior para subir o texto
                                padding: const EdgeInsets.fromLTRB(40, 25, 40, 70),
                                child: Center(
                                  child: AutoSizeText(
                                    snapshot.data!.Quote,
                                    style: const TextStyle(
                                      fontSize: 22,
                                      color: Colors.black,
                                    ),
                                    textAlign: TextAlign.center,
                                    maxLines: 5,
                                    minFontSize: 14,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        // Imagem do Kanye abaixo do balão de fala
                        Image.asset(
                          'assets/images/kanye.png',
                          width: 250,
                          height: 250,
                          fit: BoxFit.contain,
                        ),
                      ],
                    ),
                  );
                } else {
                  return const Text('Nenhuma citação encontrada.');
                }
              },
            ),
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              setState(() {
                _futureQuote = QuoteService().fetchQuote();
              });
            },
            child: const Icon(Icons.refresh),
            tooltip: 'Nova citação',
          ),
        ),
      ),
    );
  }
}