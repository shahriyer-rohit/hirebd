import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Singleton to manage asset manifest caching - loads once at app start
class AssetManifestCache {
  static final AssetManifestCache _instance = AssetManifestCache._internal();
  factory AssetManifestCache() => _instance;
  AssetManifestCache._internal();

  Set<String>? _assetPaths;
  bool _isLoading = false;

  /// Call this once at app startup (e.g., in main.dart before runApp)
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

  /// Synchronous check - returns false if manifest not loaded yet
  bool hasAsset(String? path) {
    if (path == null || path.isEmpty) return false;
    return _assetPaths?.contains(path) ?? false;
  }
}

// Transparent 1x1 PNG - decoded once, reused everywhere
final Uint8List kTransparentImage = base64Decode(
  "iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNkYAAAAAYAAjCB0C8AAAAASUVORK5CYII=",
);

/// Optimized image widget - NO async checks, instant rendering
/// Uses synchronous asset check with preloaded manifest cache.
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
    // Synchronous check - no setState, no rebuild delay
    final hasLocalAsset = AssetManifestCache().hasAsset(assetPath);

    if (hasLocalAsset) {
      // Local asset - use Image.asset with error fallback
      return Image.asset(
        assetPath!,
        width: width,
        height: height,
        fit: fit,
        cacheWidth: width != null ? (width! * 2).toInt() : null,
        cacheHeight: height != null ? (height! * 2).toInt() : null,
        errorBuilder: (_, __, ___) => _buildNetworkImage(),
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
      errorBuilder: (_, __, ___) => _buildErrorFallback(),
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
