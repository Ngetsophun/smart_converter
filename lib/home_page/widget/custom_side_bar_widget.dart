import 'package:flutter/material.dart';
import '../../widget/tool_tab.dart';

class CustomSidebarWidget extends StatelessWidget {
  final ToolTab selectedTab;
  final Function(ToolTab) onTabChanged;

  const CustomSidebarWidget({
    super.key,
    required this.selectedTab,
    required this.onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      decoration: const BoxDecoration(
        color: Color(0xFF111827),
        border: Border(
          right: BorderSide(
            color: Color(0xFF1F2937),
          ),
        ),
      ),
      child: Column(
        children: [
          Container(
            height: 80,
            alignment: Alignment.center,
            child: const Text(
              "Smart Converter",
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const Divider(color: Colors.white12),

          Expanded(
            child: ListView.builder(
              itemCount: ToolTab.values.length,
              itemBuilder: (context, index) {
                final tab = ToolTab.values[index];
                final isSelected = selectedTab == tab;

                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () => onTabChanged(tab),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFF2563EB)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            tab.icon,
                            color: Colors.white,
                            size: 20,
                          ),
                          const SizedBox(width: 12),

                          Expanded(
                            child: Text(
                              tab.title,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}