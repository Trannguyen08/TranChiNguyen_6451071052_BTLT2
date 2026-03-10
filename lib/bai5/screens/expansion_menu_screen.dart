import 'package:flutter/material.dart';
import '../utils/expansion_menu_constants.dart';

class ExpansionMenuScreen extends StatefulWidget {
  const ExpansionMenuScreen({super.key});

  @override
  State<ExpansionMenuScreen> createState() => _ExpansionMenuScreenState();
}

class _ExpansionMenuScreenState extends State<ExpansionMenuScreen> {
  final List<bool> _isExpanded = [true, false, false];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF2196F3),
        title: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              AppConstants.appBarTitle,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 2),
            Text(
              'Trần Chí Nguyên - 6451071052',
              style: TextStyle(
                color: Colors.black,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                AppConstants.headerTitle,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                AppConstants.subTitle,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black54,
                ),
              ),
              const SizedBox(height: 16),
              ExpansionPanelList(
                elevation: 1,
                expansionCallback: (index, isOpen) {
                  setState(() {
                    _isExpanded[index] = !_isExpanded[index];
                  });
                },
                children: [
                  _buildPanel(
                    index: 0,
                    title: 'Fruits',
                    items: AppConstants.fruits,
                  ),
                  _buildPanel(
                    index: 1,
                    title: 'Vegetables',
                    items: AppConstants.vegetables,
                  ),
                  _buildPanel(
                    index: 2,
                    title: 'Drinks',
                    items: AppConstants.drinks,
                  ),
                ],
              ),
              const SizedBox(height: 24),
              const Center(
                child: Text(
                  'StatefulWidget Management',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.black45,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  ExpansionPanel _buildPanel({
    required int index,
    required String title,
    required List<String> items,
  }) {
    return ExpansionPanel(
      headerBuilder: (context, isOpen) {
        return ListTile(
          title: Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),
        );
      },
      body: Column(
        children: items
            .map(
              (item) => ListTile(
                leading:
                    const Icon(Icons.circle, size: 10, color: Colors.orange),
                title: Text(item),
              ),
            )
            .toList(),
      ),
      isExpanded: _isExpanded[index],
      canTapOnHeader: true,
    );
  }
}

