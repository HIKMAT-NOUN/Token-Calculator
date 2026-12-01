
import 'package:flutter/material.dart';
import 'model.dart';

class Home extends StatefulWidget {
  const Home({Key? key}) : super(key: key);

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int numberOfModels = 1;
  String period = 'Daily';
  String tokenUnit = 'Individual tokens';

  double total = 0;
  String error = '';
  int resetCount = 0;

  List<Model> models = [
    Model(),
    Model(),
    Model(),
    Model(),
    Model()
  ];

  void clearResult() {
    total = 0;
    error = '';

    for (int i = 0; i < models.length; i++) {
      models[i].cost = 0;
    }
  }

  void calculate() {
    setState(() {
      clearResult();

      for (int i = 0; i < numberOfModels; i++) {
        if (models[i].tokens < 0 ||
            models[i].price < 0 ||
            !models[i].tokens.isFinite ||
            !models[i].price.isFinite) {
          error = 'Please enter valid positive numbers or zero.';
          return;
        }
      }

      for (int i = 0; i < numberOfModels; i++) {
        models[i].cost = models[i].calculateCost();

        if (tokenUnit == 'Million tokens') {
          models[i].cost = models[i].cost * 1000000;
        }

        total = total + models[i].cost;
      }
    });
  }

  void reset() {
    setState(() {
      numberOfModels = 1;
      period = 'Daily';
      tokenUnit = 'Individual tokens';

      for (int i = 0; i < models.length; i++) {
        models[i] = Model();
      }

      clearResult();
      resetCount++;
    });
  }

  Widget modelInput(int i) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(15),

        child: Column(
          children: [
            Text(
              'Model ${i + 1}',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              decoration: const InputDecoration(
                labelText: 'Model name (optional)',
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                models[i].name = value;
              },
            ),

            const SizedBox(height: 10),

            TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: tokenUnit == 'Million tokens'
                    ? 'Tokens in millions (e.g. 1.5)'
                    : 'Number of tokens (e.g. 1500000)',
                border: const OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  models[i].tokens = value.isEmpty
                      ? 0
                      : double.tryParse(value) ?? -1;
                  clearResult();
                });
              },
            ),

            const SizedBox(height: 10),

            TextField(
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Price per 1M tokens (\$)',
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  models[i].price = value.isEmpty
                      ? 0
                      : double.tryParse(value) ?? -1;
                  clearResult();
                });
              },
            ),

            const SizedBox(height: 15),

            Row(
              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,
              children: [
                const Text('Model Cost'),

                Text(
                  '\$${models[i].cost.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> inputs = [];

    for (int i = 0; i < numberOfModels; i++) {
      inputs.add(modelInput(i));
      inputs.add(const SizedBox(height: 10));
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),

      appBar: AppBar(
        title: const Text('Token Calculator'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        child: Center(
          child: Container(
            constraints: const BoxConstraints(
              maxWidth: 550,
            ),

            padding: const EdgeInsets.all(20),

            child: Column(
              children: [
                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Number of Models',
                      style: TextStyle(fontSize: 17),
                    ),

                    DropdownButton<int>(
                      value: numberOfModels,
                      items: const [
                        DropdownMenuItem(
                            value: 1, child: Text('1')),
                        DropdownMenuItem(
                            value: 2, child: Text('2')),
                        DropdownMenuItem(
                            value: 3, child: Text('3')),
                        DropdownMenuItem(
                            value: 4, child: Text('4')),
                        DropdownMenuItem(
                            value: 5, child: Text('5')),
                      ],

                      onChanged: (value) {
                        setState(() {
                          numberOfModels = value as int;

                          for (int i = numberOfModels;
                          i < models.length; i++) {
                            models[i] = Model();
                          }

                          clearResult();
                        });
                      },
                    ),
                  ],
                ),

                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Time Period',
                      style: TextStyle(fontSize: 17),
                    ),

                    DropdownButton<String>(
                      value: period,
                      items: const [
                        DropdownMenuItem(
                            value: 'Daily',
                            child: Text('Daily')),
                        DropdownMenuItem(
                            value: 'Weekly',
                            child: Text('Weekly')),
                        DropdownMenuItem(
                            value: 'Monthly',
                            child: Text('Monthly')),
                      ],

                      onChanged: (value) {
                        setState(() {
                          period = value as String;
                          clearResult();
                        });
                      },
                    ),
                  ],
                ),

                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Token Unit',
                      style: TextStyle(fontSize: 17),
                    ),

                    DropdownButton<String>(
                      value: tokenUnit,
                      items: const [
                        DropdownMenuItem(
                            value: 'Individual tokens',
                            child: Text('Individual tokens')),
                        DropdownMenuItem(
                            value: 'Million tokens',
                            child: Text('Million tokens')),
                      ],

                      onChanged: (value) {
                        setState(() {
                          tokenUnit = value as String;
                          clearResult();
                        });
                      },
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                Text(
                  'Enter your ${period.toLowerCase()} token usage.',
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 15),

                Column(
                  key: ValueKey(resetCount),
                  children: inputs,
                ),

                const SizedBox(height: 15),

                Text(
                  error,
                  style: const TextStyle(
                    color: Colors.red,
                  ),
                ),

                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.all(15),
                        ),

                        onPressed: calculate,
                        child: const Text('Calculate'),
                      ),
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.blue,
                          padding: const EdgeInsets.all(15),
                        ),

                        onPressed: reset,
                        child: const Text('Reset'),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                Card(
                  color: Colors.white,

                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),

                    child: Column(
                      children: [
                        Text(
                          'Total $period Spending',
                          style: const TextStyle(
                            fontSize: 20,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          '\$${total.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
