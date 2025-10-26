import 'dart:developer';
import 'dart:io' as io;
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:http/http.dart' as http;
import 'package:medi_note/core/constants/api_endpoints.dart';

class CustomImageCacheManager extends CacheManager with ImageCacheManager {
  static const key = 'customImageCache';

  static CustomImageCacheManager? _instance;

  factory CustomImageCacheManager() {
    _instance ??= CustomImageCacheManager._();
    return _instance!;
  }

  CustomImageCacheManager._()
    : super(
        Config(
          key,
          stalePeriod: const Duration(days: 7),
          maxNrOfCacheObjects: 100,
          fileService: HttpFileService(),
        ),
      );
}

class CustomImageNetwork extends StatefulWidget {
  final String src;
  final double? width;
  final double? height;
  final BoxFit? fit;
  final double? size;
  final Widget? errorBuilder;

  const CustomImageNetwork({
    super.key,
    required this.src,
    this.width,
    this.height,
    this.fit,
    this.size,
    this.errorBuilder,
  });

  /// Circular avatar helper.
  ///
  /// Returns a circular-clipped widget that displays the network image.
  /// Use like: `leading: CustomImageNetwork.circle(url, size: 45)`.
  static Widget circle(
    String url, {
    double? size,
    BoxFit? fit,
    Widget? errorBuilder,
    Color? backgroundColor,
  }) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: backgroundColor),
      clipBehavior: Clip.antiAlias,
      child: CustomImageNetwork(
        src: url,
        width: size,
        height: size,
        fit: fit ?? BoxFit.cover,
        size: size,
        errorBuilder: errorBuilder,
      ),
    );
  }

  static Widget roundedRect(
    String url, {
    double? width,
    double? height,
    BoxFit? fit,
    double borderRadius = 8.0,
    Widget? errorBuilder,
    Color? backgroundColor,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: CustomImageNetwork(
        src: url,
        width: width,
        height: height,
        fit: fit ?? BoxFit.cover,
        errorBuilder: errorBuilder,
      ),
    );
  }

  @override
  State<CustomImageNetwork> createState() => _CustomImageNetworkState();
}

class _CustomImageNetworkState extends State<CustomImageNetwork>
    with AutomaticKeepAliveClientMixin {
  // Sử dụng custom cache manager để hỗ trợ memory cache sizing
  static final _cacheManager = CustomImageCacheManager();

  // Cache cho việc validate SVG để tránh network calls không cần thiết
  static final Map<String, bool> _svgValidationCache = <String, bool>{};
  static final Map<String, String> _fullUrlCache = <String, String>{};

  Future<bool>? _isValidSvgFuture;
  String? _cachedFullUrl;

  @override
  void initState() {
    super.initState();
    _cachedFullUrl = _buildFullUrl(widget.src);
    if (!_isAssetPath(widget.src) && _isSvgByExtension(widget.src)) {
      _isValidSvgFuture = _checkSvgValidity(widget.src);
    }
  }

  @override
  void didUpdateWidget(covariant CustomImageNetwork oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.src != widget.src) {
      // rebuild cached full url and re-run svg validation if needed
      _cachedFullUrl = _buildFullUrl(widget.src);
      if (!_isAssetPath(widget.src) && _isSvgByExtension(widget.src)) {
        _isValidSvgFuture = _checkSvgValidity(widget.src);
      } else {
        _isValidSvgFuture = null;
      }
      // Force widget to rebuild with new url
      setState(() {});
    }
  }

  @override
  bool get wantKeepAlive => true;

  /// Checks if the source is an asset path - với memoization
  bool _isAssetPath(String src) {
    return _fullUrlCache.putIfAbsent(
          'asset_$src',
          () => src.startsWith('assets') ? 'true' : 'false',
        ) ==
        'true';
  }

  /// Checks if the source is a network path (not a local file) - với memoization
  bool _isNetworkPath(String src) {
    return _fullUrlCache.putIfAbsent(
          'network_$src',
          () => !src.contains(RegExp(r'/[dD]ata')) ? 'true' : 'false',
        ) ==
        'true';
  }

  /// Determines if the source appears to be an SVG based on its extension - với memoization
  bool _isSvgByExtension(String src) {
    return _fullUrlCache.putIfAbsent(
          'svg_$src',
          () => src.toLowerCase().endsWith('.svg') ? 'true' : 'false',
        ) ==
        'true';
  }

  /// Constructs the full URL, prepending the host if necessary - với caching
  String _buildFullUrl(String src) {
    return _fullUrlCache.putIfAbsent(
      'full_$src',
      () => src.startsWith('http') ? src : '${ApiEndpoints.host}$src',
    );
  }

  /// Safely converts double to int, handling infinity and NaN values
  int? _safeToInt(double? value) {
    if (value == null || !value.isFinite || value.isNaN) {
      return null;
    }
    // Giới hạn kích thước tối đa để tránh memory issues
    if (value > 2000) {
      return 2000;
    }
    if (value < 1) {
      return null;
    }
    return value.toInt();
  }

  // /// Retrieves authentication cookies for network requests.
  // Future<String> _getCookies() async {
  //   final prefs = await SharedPreferences.getInstance();
  //   final accessToken = prefs.getString(PreferenceKeys.accessToken) ?? '';
  //   final refreshToken = prefs.getString(PreferenceKeys.refreshToken) ?? '';
  //   return '$accessToken;$refreshToken'.trim() == ';'
  //       ? ''
  //       : '$accessToken;$refreshToken';
  // }

  /// Validates if a URL points to a valid SVG by checking its content - với caching
  Future<bool> _checkSvgValidity(String src) async {
    final url = _cachedFullUrl ?? _buildFullUrl(src);

    // Kiểm tra cache trước
    if (_svgValidationCache.containsKey(url)) {
      return _svgValidationCache[url]!;
    }

    try {
      // Sử dụng HEAD request thay vì GET để tiết kiệm bandwidth
      final response = await http
          .head(Uri.parse(url))
          .timeout(const Duration(seconds: 5));
      final contentType = response.headers['content-type'];

      bool isValidSvg = false;
      if (response.statusCode == 200) {
        // Kiểm tra content-type trước
        if (contentType?.contains('image/svg+xml') == true) {
          isValidSvg = true;
        } else {
          // Fallback: kiểm tra content nếu content-type không rõ ràng
          final getResponse = await http
              .get(Uri.parse(url))
              .timeout(const Duration(seconds: 5));
          isValidSvg =
              getResponse.statusCode == 200 &&
              getResponse.body.contains('<svg');
        }
      }

      // Cache kết quả
      _svgValidationCache[url] = isValidSvg;
      return isValidSvg;
    } catch (e) {
      log('SVG validation failed: $e');
      // Cache kết quả âm để tránh retry liên tục
      _svgValidationCache[url] = false;
      return false;
    }
  }

  /// Generates a cache key from a URL by removing query parameters.
  String _generateCacheKey(String url) => url.split('?').first;

  /// Fetches a cached file or downloads it if not cached.
  Future<File?> _fetchCachedFile(String url) async {
    try {
      return await _cacheManager.getSingleFile(
        url,
        key: _generateCacheKey(url),
      );
    } catch (e) {
      log('Failed to fetch cached file: $e');
      return null;
    }
  }

  /// Clears the cache for a specific URL.
  Future<void> _clearCache(String url) async {
    try {
      await _cacheManager.removeFile(_generateCacheKey(url));
    } catch (e) {
      log('Failed to clear cache: $e');
    }
  }

  /// Builds an enhanced shimmer placeholder
  Widget _buildShimmerPlaceholder() {
    return Container(
      height: widget.height,
      width: widget.width,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Colors.grey[300]!, Colors.grey[100]!, Colors.grey[300]!],
        ),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }

  /// Builds an error icon or custom error widget - cải thiện UX
  Widget _buildErrorIcon() {
    return widget.errorBuilder ??
        Container(
          height: widget.size ?? widget.height,
          width: widget.size ?? widget.width,
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(4),
          ),
          child: Icon(
            Icons.image_not_supported_outlined,
            size: widget.size ?? 24,
            color: Colors.grey[400],
          ),
        );
  }

  /// Builds an SVG image from a cached file - với progressive loading
  Widget _buildSvgImage(String url) {
    return FutureBuilder<File?>(
      future: _fetchCachedFile(url),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return _buildShimmerPlaceholder();
        }
        if (snapshot.hasError ||
            snapshot.data == null ||
            !snapshot.data!.existsSync()) {
          return _buildErrorIcon();
        }
        try {
          return RepaintBoundary(
            child: SvgPicture.file(
              snapshot.data!,
              height: widget.size ?? widget.height,
              width: widget.size ?? widget.width,
              fit: widget.fit ?? BoxFit.cover,
              placeholderBuilder: (context) => _buildShimmerPlaceholder(),
            ),
          );
        } catch (e) {
          log('SVG rendering failed: $e');
          return _buildErrorIcon();
        }
      },
    );
  }

  /// Builds the main image widget based on source type - tối ưu hiệu năng
  Widget _buildImage() {
    final url = _cachedFullUrl ?? _buildFullUrl(widget.src);
    if (_isSvgByExtension(widget.src)) {
      return FutureBuilder<bool>(
        future: _isValidSvgFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return _buildShimmerPlaceholder();
          }
          if (snapshot.hasError || snapshot.data != true) {
            _clearCache(url);
            return _buildErrorIcon();
          }
          return _buildSvgImage(url);
        },
      );
    } else {
      // debugPrint('Loading image from URL: $url');
      return RepaintBoundary(
        child: CachedNetworkImage(
          cacheManager: _cacheManager,
          imageUrl: url,
          height: widget.size ?? widget.height,
          width: widget.size ?? widget.width,
          fit: widget.fit,
          filterQuality: FilterQuality.high,
          maxHeightDiskCache:
              1000, // 0 = no limit in flutter_cache_manager (use default)
          maxWidthDiskCache: 1000,
          placeholder: (context, url) => _buildShimmerPlaceholder(),
          errorWidget: (context, url, error) {
            _clearCache(url);
            if (error.toString().contains('Invalid image data')) {
              return FallbackImageLoader(
                url: url,
                buildErrorIcon: _buildErrorIcon,
                buildSvgImage: _buildSvgImage,
              );
            }
            return _buildErrorIcon();
          },
          fadeInDuration: const Duration(milliseconds: 200),
          fadeOutDuration: const Duration(milliseconds: 200),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context); // Gọi super.build() cho AutomaticKeepAliveClientMixin

    // Nếu src rỗng hoặc chỉ chứa khoảng trắng -> trả về fallback/error ngay lập tức
    if (widget.src.trim().isEmpty) {
      return _buildErrorIcon();
    }

    if (_isAssetPath(widget.src)) {
      // Tối ưu cho asset images
      return RepaintBoundary(
        child: SvgPicture.asset(
          widget.src,
          height: widget.size ?? widget.height,
          width: widget.size ?? widget.width,
          fit: widget.fit ?? BoxFit.cover,
          placeholderBuilder: (context) => _buildShimmerPlaceholder(),
        ),
      );
    }

    return _isNetworkPath(widget.src)
        ? _buildImage()
        : RepaintBoundary(
            child: Image.file(
              io.File(widget.src),
              height: widget.size ?? widget.height,
              width: widget.size ?? widget.width,
              fit: widget.fit ?? BoxFit.cover,
              cacheHeight: _safeToInt(widget.height),
              cacheWidth: _safeToInt(widget.width),
              filterQuality: FilterQuality.high,
              errorBuilder: (context, error, stackTrace) => _buildErrorIcon(),
            ),
          );
  }

  @override
  void dispose() {
    // Cleanup khi widget bị dispose
    _isValidSvgFuture = null;
    _cachedFullUrl = null;
    super.dispose();
  }
}

class FallbackImageLoader extends StatefulWidget {
  final String url;
  final Widget Function() buildErrorIcon;
  final Widget Function(String) buildSvgImage;

  const FallbackImageLoader({
    super.key,
    required this.url,
    required this.buildErrorIcon,
    required this.buildSvgImage,
  });

  @override
  State<FallbackImageLoader> createState() => _FallbackImageLoaderState();
}

class _FallbackImageLoaderState extends State<FallbackImageLoader> {
  bool? _isSvg;
  static final Map<String, bool> _contentTypeCache = <String, bool>{};

  @override
  void initState() {
    super.initState();
    _checkContentType();
  }

  Future<void> _checkContentType() async {
    // Kiểm tra cache trước
    if (_contentTypeCache.containsKey(widget.url)) {
      if (mounted) {
        setState(() {
          _isSvg = _contentTypeCache[widget.url];
        });
      }
      return;
    }

    try {
      final response = await http
          .head(Uri.parse(widget.url))
          .timeout(const Duration(seconds: 3));
      final contentType = response.headers['content-type'];
      final isSvg = contentType?.contains('image/svg+xml') ?? false;

      // Cache kết quả
      _contentTypeCache[widget.url] = isSvg;

      if (mounted) {
        setState(() {
          _isSvg = isSvg;
        });
      }
    } catch (e) {
      log('Content type check failed: $e');
      // Cache kết quả âm
      _contentTypeCache[widget.url] = false;
      if (mounted) {
        setState(() => _isSvg = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isSvg == null) {
      return Container(
        height: 50,
        width: 50,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.grey[300]!, Colors.grey[100]!, Colors.grey[300]!],
          ),
          borderRadius: BorderRadius.circular(4),
        ),
      );
    }
    return _isSvg! ? widget.buildSvgImage(widget.url) : widget.buildErrorIcon();
  }
}
