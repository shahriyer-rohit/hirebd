
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AssetManifestCache {
  static final AssetManifestCache _instance = AssetManifestCache._internal();
  factory AssetManifestCache() => _instance;
  AssetManifestCache._internal();

  Set<String>? _assetPaths;
  bool _isLoading = false;

  static Future<void> preload() async {
    await _instance._loadManifest();
  }

  Future<void> _loadManifest() async {
    if (_assetPaths != null || _isLoading) return;
    _isLoading = true;
    try {
      final manifestJson = await rootBundle.loadString('AssetManifest.json');
      final Map<String, dynamic> manifest = json.decode(manifestJson);
      _assetPaths = manifest.keys.toSet();
    } catch (_) {
      _assetPaths = {};
    }
    _isLoading = false;
  }

  bool hasAsset(String? path) {
    if (path == null || path.isEmpty) return false;
    return _assetPaths?.contains(path) ?? false;
  }
}

final kTransparentImage = base64Decode(
  "iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNkYAAAAAYAAjCB0C8AAAAASUVORK5CYII=",
);

class RobustImage extends StatelessWidget {
  final String? assetPath;
  final String fallbackQuery;
  final double? width;
  final double? height;
  final BoxFit fit;
  final double borderRadius;

  const RobustImage({
    Key? key,
    this.assetPath,
    required this.fallbackQuery,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius = 8.0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: _buildImage(),
    );
  }

  Widget _buildImage() {
    final hasLocalAsset = AssetManifestCache().hasAsset(assetPath);

    if (hasLocalAsset) {
      return Image.asset(
        assetPath!,
        width: width,
        height: height,
        fit: fit,
        cacheWidth: width != null ? (width! * 2).toInt() : null,
        cacheHeight: height != null ? (height! * 2).toInt() : null,
        errorBuilder: (context, error, stackTrace) => _buildNetworkImage(),
      );
    }

    return _buildNetworkImage();
  }

  Widget _buildNetworkImage() {
    final seed = fallbackQuery.trim().isEmpty
        ? 'service'
        : fallbackQuery.replaceAll(' ', '');
    final w = (width ?? 400).toInt();
    final h = (height ?? 300).toInt();
    final url = 'https://picsum.photos/seed/$seed/$w/$h';

    return Image.network(
      url,
      width: width,
      height: height,
      fit: fit,
      cacheWidth: width != null ? (width! * 2).toInt() : null,
      cacheHeight: height != null ? (height! * 2).toInt() : null,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return Container(
          width: width,
          height: height,
          color: Colors.grey.shade100,
          child: Center(
            child: SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                value: loadingProgress.expectedTotalBytes != null
                    ? loadingProgress.cumulativeBytesLoaded /
                        loadingProgress.expectedTotalBytes!
                    : null,
                color: Colors.blue.shade300,
              ),
            ),
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) => _buildErrorFallback(),
    );
  }

  Widget _buildErrorFallback() {
    return Container(
      width: width,
      height: height,
      color: Colors.grey.shade100,
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.broken_image_outlined,
            color: Colors.grey.shade400,
            size: 24,
          ),
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            child: Text(
              fallbackQuery,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: Colors.grey.shade500, fontSize: 10),
            ),
          ),
        ],
      ),
    );
  }
}

