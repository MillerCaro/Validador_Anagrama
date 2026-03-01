import 'package:flutter/material.dart';

class AnagramaVista extends StatefulWidget {
  const AnagramaVista({super.key});

  @override
  State<AnagramaVista> createState() => _AnagramaVistaState();
}

class _AnagramaVistaState extends State<AnagramaVista> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _firstController = TextEditingController();
  final TextEditingController _secondController = TextEditingController();

  String _resultMessage = '';
  bool _isAnagram = false;

  @override
  void dispose() {
    _firstController.dispose();
    _secondController.dispose();
    super.dispose();
  }

  String _normalize(String input) {
    final onlyLetters = input.toLowerCase().replaceAll(
      RegExp(r'[^a-záéíóúüñ]'),
      '',
    );
    final chars = onlyLetters.split('')..sort();
    return chars.join();
  }

  void _checkAnagrams() {
    if (!_formKey.currentState!.validate()) return;

    final normalized1 = _normalize(_firstController.text);
    final normalized2 = _normalize(_secondController.text);

    setState(() {
      if (normalized1 == normalized2) {
        _isAnagram = true;
        _resultMessage = '¡Son anagramas!';
      } else {
        _isAnagram = false;
        _resultMessage = 'No son anagramas.';
      }
    });
  }

  String? _validator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Este campo es obligatorio';
    }

    if (!RegExp(r'[a-zA-Záéíóúüñ]').hasMatch(value)) {
      return 'Debe contener letras';
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Verificador de Anagramas')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'App anagramas profesor Fray.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),

              const SizedBox(height: 24),

              TextFormField(
                controller: _firstController,
                validator: _validator,
                decoration: const InputDecoration(
                  labelText: 'Primera palabra o frase',
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: _secondController,
                validator: _validator,
                decoration: const InputDecoration(
                  labelText: 'Segunda palabra o frase',
                  border: OutlineInputBorder(),
                ),
                onFieldSubmitted: (_) => _checkAnagrams(),
              ),

              const SizedBox(height: 24),

              SizedBox(
                height: 48,
                child: ElevatedButton(
                  onPressed: _checkAnagrams,
                  child: const Text('Verificar'),
                ),
              ),

              const SizedBox(height: 24),

              if (_resultMessage.isNotEmpty)
                Center(
                  child: Text(
                    _resultMessage,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: _isAnagram ? Colors.green : Colors.red,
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
