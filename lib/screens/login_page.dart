import 'package:flutter/material.dart';
import '../widgets/shared.dart';

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  String email = '', password = '';
  bool loading = false;

  void _submit() async {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();
    setState(() => loading = true);
    await Future.delayed(Duration(milliseconds: 700)); // simula auth
    setState(() => loading = false);
    Navigator.pushReplacementNamed(context, '/home');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 18, vertical: 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                CircleAvatar(backgroundColor: pastelSecondary, child: Icon(Icons.book, color: Colors.white)),
                SizedBox(width: 12),
                Text('Bem-vindx', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              ]),
              SizedBox(height: 24),
              roundedCard(
                padding: EdgeInsets.all(18),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        decoration: InputDecoration(labelText: 'Email'),
                        keyboardType: TextInputType.emailAddress,
                        validator: (v) => (v == null || !v.contains('@')) ? 'Email inválido' : null,
                        onSaved: (v) => email = v ?? '',
                      ),
                      SizedBox(height: 12),
                      TextFormField(
                        decoration: InputDecoration(labelText: 'Senha'),
                        obscureText: true,
                        validator: (v) => (v == null || v.length < 6) ? 'Senha curta' : null,
                        onSaved: (v) => password = v ?? '',
                      ),
                      SizedBox(height: 18),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: loading ? null : _submit,
                          child: loading ? SizedBox(height: 18, width: 18, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)) : Text('Entrar'),
                        ),
                      ),
                      TextButton(onPressed: () => Navigator.pushNamed(context, '/register'), child: Text('Criar conta')),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}