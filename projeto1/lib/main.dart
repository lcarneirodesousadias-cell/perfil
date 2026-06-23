import 'package:flutter/material.dart';
void main() {

  runApp(const MyApp());

}

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  @override

  Widget build(BuildContext context) {

    return MaterialApp(

      title: 'perfil',

      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 224, 4, 4)),

      ),

      home: const MyHomePage(title: 'meu perfil'),

    );

  }

}

class MyHomePage extends StatefulWidget {

  const MyHomePage({super.key, required this.title});
  final String title;
  @override

  State<MyHomePage> createState() => _MyHomePageState();

}

class _MyHomePageState extends State<MyHomePage> {
   int _paginaAtual = 0;
 final List<Widget> paginas = [

    const SobrePage(),
    const FormacaoPage(),

    const ContatoPage(),
  ]; 
  void selecionarPagina(int indice) {

    setState(() {

      _paginaAtual = indice;

    });

  }
  @override

  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        backgroundColor: const Color.fromARGB(255, 224, 4, 4),

        title: Text(widget.title),

      ),
      drawer: Drawer(
        child: ListView(
           padding: EdgeInsets.zero,
           children: [
             const DrawerHeader(
               decoration: BoxDecoration(
                 color: Color.fromARGB(255, 224, 4, 4),
               ),
               child: Column(
                 mainAxisAlignment: MainAxisAlignment.center,
                 children: [
                   CircleAvatar(
                     radius: 40,
                     backgroundImage: AssetImage('assets/images/perfil.jpeg'),
                   ),
                   SizedBox(height: 10),
                   Text(
                     'Leonarda Dias',
                     style: TextStyle(fontSize: 18, color: Color.fromARGB(255, 36, 15, 15)),
                   ),
                 ],
               ),
             ),
             ListTile(
               leading: const Icon(Icons.info),
               title: const Text('Sobre Mim'),
               onTap: () {
                 Navigator.pop(context);
                 selecionarPagina(0);
               },
             ),
             ListTile(
               leading: const Icon(Icons.school),
               title: const Text('Formacao'),
               onTap: () {
                 Navigator.pop(context);
                 selecionarPagina(1);
               },
             ),
             ListTile(
               leading: const Icon(Icons.contact_phone),
               title: const Text('Contato'),
               onTap: () {
                 Navigator.pop(context);
                 selecionarPagina(2);
               },
             ),
           ],
        ),
      ),

      body: paginas[_paginaAtual],
      bottomNavigationBar: BottomNavigationBar(

        currentIndex: _paginaAtual,

        onTap: selecionarPagina,

        items: const [

          BottomNavigationBarItem(

            icon: Icon(Icons.info),

            label: 'Sobre Mim',

          ),
          BottomNavigationBarItem(

            icon: Icon(Icons.school),

            label: 'Formação',

          ),

          BottomNavigationBarItem(

            icon: Icon(Icons.contact_phone),

            label: 'Contato',

          ),


        ],

      ),

    );

  }

}

class SobrePage extends StatelessWidget {

  const SobrePage({super.key});
  
  Widget _buildInfoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, size: 28),
          const SizedBox(width: 12),
          Text(text, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
  @override

  Widget build(BuildContext context) {

    return ListView(

        padding: const EdgeInsets.all(16.0),

        children: [

          const Center(

            child: Text(

              'QUEM EU SOU',

              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),

            ),

          ),

          const SizedBox(height: 20),

          Image.asset('assets/images/perfil.jpeg', height: 350),

          const SizedBox(height: 20),
          _buildInfoRow(Icons.person, 'Nome: Leonarda Dias'),

          _buildInfoRow(Icons.work, 'Profissão: Desenvolvedora de Front-end'),

          _buildInfoRow(Icons.location_city, 'Instituição: UESPI'),

          _buildInfoRow(Icons.cake, 'Idade: 23 anos'),

        ],

      );

  }
}
  
  class FormacaoPage extends StatelessWidget {

  const FormacaoPage({super.key});

  @override

  Widget build(BuildContext context) {

    return ListView(

      padding: const EdgeInsets.all(16.0),

      children: [
        Card(child: ListTile(
          leading: const Icon(Icons.school),
          title: const Text('Formação Acadêmica'),
          subtitle: const Text('Bacharelado em Ciência da Computação - UESPI'),
        ),),
      ],);
  }
}

class ContatoPage extends StatelessWidget {

  const ContatoPage({super.key});

  @override

  Widget build(BuildContext context) {

    return ListView(

      padding: const EdgeInsets.all(16.0),

      children: [
        Card(child: ListTile(
          leading: const Icon(Icons.email),
          title: const Text('Email'),
          subtitle: const Text('leonarda.dias@gmail.com'),
        ),),
        Card(child: ListTile(
          leading: const Icon(Icons.phone),
          title: const Text('Telefone'),
          subtitle: const Text('(89) 99435-6004'),
        ),),
        Card(child: ListTile(
          leading: const Icon(Icons.link),
          title: const Text('GitHub'),
          subtitle: const Text('lcarneirodesousadias'),
        ),),
        Card(child: ListTile(
          leading: const Icon(Icons.location_city),
          title: const Text('endereço'),
          subtitle: const Text('Floriano, Piauí, Brasil'),
        ),),
      ],
    );
  }
}

