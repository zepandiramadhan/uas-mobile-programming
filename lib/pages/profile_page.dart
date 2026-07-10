import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Card(
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const CircleAvatar(
                      radius: 55,
                      backgroundColor: Colors.blue,
                      child: Icon(
                        Icons.person,
                        size: 60,
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      "Zepandi Ramadhan",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const Divider(height: 30),

                    ListTile(
                      leading: const Icon(Icons.badge),
                      title: const Text("NIM"),
                      subtitle: const Text("2303311349"),
                    ),

                    ListTile(
                      leading: const Icon(Icons.school),
                      title: const Text("Program Studi"),
                      subtitle: const Text("S1 Informatika"),
                    ),

                    ListTile(
                      leading: const Icon(Icons.account_balance),
                      title: const Text("Universitas"),
                      subtitle:
                      const Text("Universitas Satya Terra Bhinneka"),
                    ),

                    ListTile(
                      leading: const Icon(Icons.phone_android),
                      title: const Text("Mata Kuliah"),
                      subtitle:
                      const Text("Pemrograman Aplikasi Mobile"),
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      "Ujian Akhir Semester\nPemrograman Aplikasi Mobile",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}