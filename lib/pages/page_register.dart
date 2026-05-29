import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:hello_word/pages/page_login.dart';
import 'package:http/http.dart' as http;

import '../services/api_service.dart';


class PageRegister extends StatefulWidget {
  const PageRegister({super.key});

  @override
  State<PageRegister> createState() => _PageRegisterState();
}

class _PageRegisterState extends State<PageRegister> {

  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _emailController = TextEditingController();
  final _namaLengkapController = TextEditingController();

  void register() async{
    if(_usernameController.text.isEmpty || _usernameController.text.isEmpty || _emailController.text.isEmpty || _namaLengkapController.text.isEmpty){
      _showSnackBar("semua field harus diisi");
      return;
      print("semua fiel harus diisi");
    }

    try{
      //mengirim data ke register.php
      final response = await http.post(
        Uri.parse(ApiService.urlRegister),
        body: {
          'username' : _usernameController.text,
          'password' : _passwordController.text,
          'email' : _emailController.text,
          'fullname' : _namaLengkapController.text,
        },
      );

      final data = jsonDecode(response.body);

      if(data['is_success']) {
        _showSnackBar("Registrasi berhasil");
        //kita arahkan page login
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => PageLogin()),
        );
      }else{
        _showSnackBar(data['message']);
      }
    } catch(e){
      _showSnackBar("Terjadi kesalahan: saat melakukan registrasi $e");
    }
  }

  void _showSnackBar(String message){
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text("Register"),
          backgroundColor: Colors.orange,
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: TextField(
                    controller: _usernameController,
                    decoration: InputDecoration(
                      labelText: "username",
                      border: OutlineInputBorder(),
                    ),
                  )
              ),
              Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: TextField(
                    controller: _passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: "password",
                      border: OutlineInputBorder(),
                    ),
                  )
              ),
              Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: TextField(
                    controller: _emailController,
                    decoration: InputDecoration(
                      labelText: "email",
                      border: OutlineInputBorder(),
                    ),
                  )
              ),
              Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: TextField(
                    controller: _namaLengkapController,
                    decoration: InputDecoration(
                      labelText: "nama lengkap",
                      border: OutlineInputBorder(),
                    ),
                  )
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),
                  onPressed: register,
                  child: const Text("Register"),
                ),
              )
            ],
          ),
        )
    );
  }
}