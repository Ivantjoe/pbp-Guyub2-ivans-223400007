import 'package:flutter/material.dart';

import 'main.dart';

const warnaStatus = {
  'To Do': (Color(0xFFECEFF1), Color(0xFF455A64)),
  'In Progress': (Color(0xFFE3F2FD), Color(0xFF1565C0)),
  'Review': (Color(0xFFFFF8E1), Color(0xFF8D6E00)),
  'Done': (Color(0xFFE8F5E9), Color(0xFF2E7D32)),
};

class KartuBacklog extends StatelessWidget {
  const KartuBacklog({
    super.key,
    required this.item,
    this.terpilih = false,
    this.onTap,
  });

  final ItemBacklog item;
  final bool terpilih;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;
    final (latar, depan) =
        warnaStatus[item.status] ??
        (skema.surfaceContainerHighest, skema.onSurface);

    return Card.outlined(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      color: terpilih ? skema.secondaryContainer : null,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    item.kode,
                    style: teks.labelMedium?.copyWith(
                      color: skema.onSurfaceVariant,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: latar,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      item.status,
                      style: teks.labelMedium?.copyWith(color: depan),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(item.judul, style: teks.titleMedium),
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(
                    item.jenis == 'bug'
                        ? Icons.bug_report_outlined
                        : Icons.bookmark_outline,
                    size: 18,
                    color: skema.onSurfaceVariant,
                  ),
                  const SizedBox(width: 4),
                  Text(item.jenis, style: teks.bodySmall),
                  const SizedBox(width: 16),
                  Icon(
                    Icons.bolt_outlined,
                    size: 18,
                    color: skema.onSurfaceVariant,
                  ),
                  const SizedBox(width: 4),
                  Text('${item.poin} poin', style: teks.bodySmall),
                  const Spacer(),
                  CircleAvatar(
                    radius: 12,
                    backgroundColor: skema.primaryContainer,
                    child: Text(
                      item.penanggungJawab?.substring(0, 1).toUpperCase() ??
                          '?',
                      style: teks.labelSmall,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      item.penanggungJawab ?? 'Belum dipegang',
                      style: teks.bodySmall,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}