import 'package:flutter/material.dart';

import '../surface.dart';

class EmptyBoard extends StatelessWidget {
  const EmptyBoard({super.key, required this.captain});

  final bool captain;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Surface(
      padding: 28,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 28),
        child: Column(
          children: [
            Icon(Icons.grid_view_rounded, color: colors.primary, size: 30),
            const SizedBox(height: 13),
            Text(
              'Chưa có ván đã lưu',
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            Text(
              captain
                  ? 'Tạo ván mới để mở Keycard.'
                  : 'Nhập mã do Captain gửi để mở bàn.',
              style: TextStyle(color: colors.onSurfaceVariant, fontSize: 15),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
