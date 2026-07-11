import 'package:flutter/material.dart';

class MarkdownToolbar extends StatelessWidget {
  final Function(String prefix, String suffix) onInsert;

  const MarkdownToolbar({super.key, required this.onInsert});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(8),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            _buildButton('B', () => onInsert('**', '**')),
            _buildButton('I', () => onInsert('*', '*')),
            _buildButton('S', () => onInsert('~~', '~~')),
            const SizedBox(width: 8),
            _buildButton('H1', () => onInsert('# ', '')),
            _buildButton('H2', () => onInsert('## ', '')),
            _buildButton('H3', () => onInsert('### ', '')),
            const SizedBox(width: 8),
            _buildButton('•', () => onInsert('- ', '')),
            _buildButton('1.', () => onInsert('1. ', '')),
            _buildButton('□', () => onInsert('- [ ] ', '')),
            const SizedBox(width: 8),
            _buildButton('>', () => onInsert('> ', '')),
            _buildButton('`', () => onInsert('`', '`')),
            _buildButton('```', () => onInsert('```\n', '\n```')),
            const SizedBox(width: 8),
            _buildButton('🔗', () => onInsert('[', '](url)')),
            _buildButton('📷', () => onInsert('![', '](url)')),
            _buildButton('📋', () => onInsert('\n| Col1 | Col2 |\n|------|------|\n| ', ' |\n')),
          ],
        ),
      ),
    );
  }

  Widget _buildButton(String label, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(4),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          child: Text(
            label,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
