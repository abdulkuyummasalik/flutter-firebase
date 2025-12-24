import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

// perintah tambahan untuk firebase
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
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
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  void simpanData() async {
    // menyimpan data dummy
    try {
      await firestore.collection("pengguna").doc("daftarpengguna").set({
        "nama": "Khoyum Masalik",
        "alamat": "Kota Bogor",
        "hp": "081327765344",
      });
    } catch (e) {
      print(e);
    }
  }

  @override
  void initState() {
    // cek status koneksi berhasil atau tidaknya ke firebase
    FirebaseApp app = Firebase.app();
    print('Berhasil konek ke Project: ${app.options.projectId}');
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [const Text('You have pushed the button this many times:')],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: simpanData,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
