
import 'package:flutter/material.dart';
import 'package:hire_bd/models/provider_model.dart';
import 'package:hire_bd/utils/sample_data.dart';
import 'asset_image.dart';

class ProviderCard extends StatefulWidget {
  final ProviderModel provider;
  final VoidCallback? onTap;
  final String? highlightQuery;

  const ProviderCard({Key? key, required this.provider, this.onTap, this.highlightQuery}) : super(key: key);

  @override
  State<ProviderCard> createState() => _ProviderCardState();
}

class _ProviderCardState extends State<ProviderCard> {
  void toggleFavorite() {
    setState(() {
      if (favoriteProviderIds.contains(widget.provider.id)) {
        favoriteProviderIds.remove(widget.provider.id);
      } else {
        favoriteProviderIds.add(widget.provider.id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = widget.provider;
    final isFavorite = favoriteProviderIds.contains(provider.id);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(13),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: widget.onTap,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                RobustImage(
                  assetPath: 'assets/images/providers/${provider.id}.jpg',
                  fallbackQuery: '${provider.name} portrait',
                  width: 80,
                  height: 80,
                  borderRadius: 12,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: _HighlightText(
                              text: provider.name,
                              query: widget.highlightQuery ?? '',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                          if (provider.isVerified)
                            const Padding(
                              padding: EdgeInsets.only(right: 8.0),
                              child: Icon(
                                Icons.verified,
                                color: Colors.blue,
                                size: 16,
                              ),
                            ),
                          InkWell(
                            borderRadius: BorderRadius.circular(16),
                            onTap: toggleFavorite,
                            child: Padding(
                              padding: const EdgeInsets.all(6.0),
                              child: Icon(
                                isFavorite ? Icons.favorite : Icons.favorite_border,
                                color: isFavorite ? Colors.redAccent : Colors.grey.shade400,
                                size: 18,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        provider.serviceName,
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(
                            Icons.star_rounded,
                            color: Colors.amber.shade700,
                            size: 18,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            provider.rating.toStringAsFixed(1),
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.green.withAlpha(26),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              '৳${provider.startingPrice.toStringAsFixed(0)}',
                              style: const TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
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

class _HighlightText extends StatelessWidget {
  final String text;
  final String query;
  final TextStyle? style;

  const _HighlightText({Key? key, required this.text, required this.query, this.style}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (query.trim().isEmpty) return Text(text, style: style);

    final lower = text.toLowerCase();
    final q = query.toLowerCase();
    final spans = <TextSpan>[];
    int start = 0;

    while (true) {
      final idx = lower.indexOf(q, start);
      if (idx < 0) {
        spans.add(TextSpan(text: text.substring(start), style: style));
        break;
      }
      if (idx > start) spans.add(TextSpan(text: text.substring(start, idx), style: style));
      spans.add(TextSpan(text: text.substring(idx, idx + q.length), style: style?.copyWith(backgroundColor: Colors.yellow.shade200)));
      start = idx + q.length;
    }

    return RichText(text: TextSpan(children: spans, style: style));
  }
}

