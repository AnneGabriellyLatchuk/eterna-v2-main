import 'package:flutter/material.dart';
import '../widgets/shared.dart';

class RegisterPage extends StatefulWidget {
  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  String name = '', email = '', password = '';
  bool loading = false;

  void _submit() async {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();
    setState(() => loading = true);
    await Future.delayed(Duration(milliseconds: 800));
    setState(() => loading = false);
    Navigator.pushReplacementNamed(context, '/home');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Cadastro')),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(18),
          child: roundedCard(
            padding: EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    decoration: InputDecoration(labelText: 'Nome'),
                    validator: (v) => (v == null || v.isEmpty) ? 'Informe o nome' : null,
                    onSaved: (v) => name = v ?? '',
                  ),
                  SizedBox(height: 12),
                  TextFormField(
                    decoration: InputDecoration(labelText: 'Email'),
                    validator: (v) => (v == null || !v.contains('@')) ? 'Email inválido' : null,
                    onSaved: (v) => email = v ?? '',
                  ),
                  SizedBox(height: 12),
                  TextFormField(
                    decoration: InputDecoration(labelText: 'Senha'),
                    obscureText: true,
                    validator: (v) => (v == null || v.length < 6) ? 'Senha muito curta' : null,
                    onSaved: (v) => password = v ?? '',
                  ),
                  SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(onPressed: loading ? null : _submit, child: loading ? CircularProgressIndicator(color: Colors.white) : Text('Criar Conta')),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}