import 'package:flutter/material.dart';
import 'package:lab2_flutter_gui/base/res/styles/app_styles.dart';

class AppTicketTabs extends StatelessWidget {
  final String firstTab;
  final String secondTab;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  const AppTicketTabs({
    super.key,
    required this.firstTab,
    required this.secondTab,
    required this.selectedIndex,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(3.5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        color: const Color(0xFFF4F6FD),
      ),
      child: Row(
        children: [
          _tab(label: firstTab, index: 0),
          _tab(label: secondTab, index: 1),
        ],
      ),
    );
  }

  Widget _tab({required String label, required int index}) {
    final selected = selectedIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => onChanged(index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: selected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(50),
          ),
          child: Center(
            child: Text(
              label,
              style: AppStyles.headlineStyle4.copyWith(
                color: selected ? AppStyles.textColor : Colors.grey.shade500,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
