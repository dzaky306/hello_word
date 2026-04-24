import 'package:flutter/material.dart';
import 'package:hello_word/main.dart';

class PageSimpleForm extends StatefulWidget {
  const PageSimpleForm({super.key});

  @override
  State<PageSimpleForm> createState() => _PageSimpleFormState();
}

class _PageSimpleFormState extends State<PageSimpleForm> {

  TextEditingController txtUsername = TextEditingController();
  TextEditingController txtPassword = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Page Simple Form'),
        backgroundColor: Colors.lightBlueAccent,
      ),
      body: Column(
        children: [

          const SizedBox(height: 20),

          Card(
            margin: const EdgeInsets.all(10),
            child: Container(
              width: double.infinity,
              height: 80,
              padding: const EdgeInsets.all(15),
              color: Colors.lightBlue,
              alignment: Alignment.centerLeft,
              child: const Text(
                "Form Simple Login",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(height: 10),

          Container(
            margin: const EdgeInsets.all(10),
            child: TextFormField(
              controller: txtUsername,
              decoration: const InputDecoration(
                labelText: 'Username',
                labelStyle: TextStyle(color: Colors.lightBlue),
              ),
            ),
          ),

          const SizedBox(height: 10),

          Container(
            margin: const EdgeInsets.all(10),
            child: TextFormField(
              controller: txtPassword,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password',
                labelStyle: TextStyle(color: Colors.lightBlue),
              ),
            ),
          ),

          const SizedBox(height: 10),

          SizedBox(
            width: 200,
            child: ElevatedButton(
              onPressed: () {

                String username = txtUsername.text;
                String password = txtPassword.text;

                String userBenar = "admin";
                String passBenar = "admin";

                if (username == userBenar && password == passBenar) {

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const PageUtama(),
                    ),
                  );

                } else {

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Password salah"),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              child: const Text("Login"),
            ),
          ),
        ],
      ),
    );
  }
}