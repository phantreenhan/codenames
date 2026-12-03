import 'package:flutter/material.dart';

class HelpDialog extends StatelessWidget {
  const HelpDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Cách chơi'),
      content: const SizedBox(
        width: 408,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _HelpStep(
                icon: Icons.shield_outlined,
                text:
                    'Captain tạo ván, gửi mã cho người chơi và giữ kín Keycard.',
              ),
              _HelpStep(
                icon: Icons.grid_view_rounded,
                text:
                    'Người chơi chọn lại ván đã lưu hoặc nhập mã. Mỗi lượt, Captain đưa một từ gợi ý và số thẻ liên quan.',
              ),
              _HelpStep(
                icon: Icons.touch_app_outlined,
                text:
                    'Lật thẻ đúng phe để đoán tiếp. Lật thẻ trung lập hoặc của đối thủ thì chuyển lượt. Lật bẫy đen thì thua ngay.',
              ),
              _HelpStep(
                icon: Icons.emoji_events_outlined,
                text:
                    'Đội mở hết thẻ của mình trước sẽ thắng. Dùng một màn hình chung để cả nhóm theo dõi các thẻ đã lật.',
              ),
            ],
          ),
        ),
      ),
      actions: [
        FilledButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Đóng'),
        ),
      ],
    );
  }
}

class _HelpStep extends StatelessWidget {
  const _HelpStep({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 13),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Theme.of(context).colorScheme.primary, size: 19),
          const SizedBox(width: 11),
          Expanded(child: Text(text, style: const TextStyle(height: 1.4))),
        ],
      ),
    );
  }
}
