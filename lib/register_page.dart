import 'package:flutter/material.dart';
import 'custom_button.dart';
import 'user_store.dart';
import 'validators.dart';

class RegisterPage extends StatefulWidget {
  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Cadastro"),
        backgroundColor: Colors.black,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.black, Colors.deepPurple.shade900],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: MediaQuery.of(context).size.height -
                    kToolbarHeight -
                    MediaQuery.of(context).padding.top -
                    MediaQuery.of(context).padding.bottom,
              ),
              child: Center(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "Criar Conta",
                          style: TextStyle(
                            fontSize: 28,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 30),

                        _input("Nome", nameController, false),
                        SizedBox(height: 15),

                        _input("Email", emailController, false),
                        SizedBox(height: 15),

                        _input("Senha", passwordController, true),

                        SizedBox(height: 25),

                        GlowButton(
                          text: "Cadastrar",
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              UserStore.email = emailController.text;
                              UserStore.password = passwordController.text;

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    "Conta criada com sucesso!",
                                  ),
                                  backgroundColor: Colors.deepPurple,
                                ),
                              );

                              Future.delayed(Duration(seconds: 1), () {
                                Navigator.pop(context);
                              });
                            }
                          },
                        ),

                        SizedBox(height: 30),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _input(
      String hint,
      TextEditingController controller,
      bool isPassword,
      ) {
    return TextFormField(
      controller: controller,
      obscureText: isPassword,
      style: TextStyle(color: Colors.white),

      validator: (value) {
        if (hint == "Email") {
          return Validators.email(value);
        }

        if (hint == "Senha") {
          return Validators.password(value);
        }

        return Validators.requiredField(value);
      },

      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: Colors.white54),

        errorStyle: TextStyle(
          color: Colors.redAccent,
          fontWeight: FontWeight.bold,
        ),

        filled: true,
        fillColor: Colors.white10,

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Colors.purpleAccent,
            width: 2,
          ),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Colors.white12,
          ),
        ),
      ),
    );
  }
}