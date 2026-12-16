import 'dart:math';

import 'package:dots_indicator/dots_indicator.dart';
import 'package:extended_image/extended_image.dart';
import 'package:fl_utils/fl_utils.dart';
import 'package:material_ui/material_ui.dart';

import 'hero_widget.dart';
import 'image_zoom.dart';

void openImageGallery({
  required BuildContext context,
  required List<String> images,
  int focusIndex = 0,
  String? heroTag,
  bool rootNavigator = false,
  Function(String url)? onDownload,
  List<Widget>? actions,
}) {
  Navigator.of(context, rootNavigator: rootNavigator).push(
    PageRouteBuilder(
      opaque: false,
      barrierColor: Colors.transparent,
      barrierDismissible: true,
      pageBuilder: (c, a1, a2) => Material(
        color: Colors.transparent,
        child: ImageGalleryWidget(
          images: images,
          focusIndex: focusIndex,
          heroTag: heroTag,
          onDownload: onDownload,
          actions: actions,
        ),
      ),
      transitionsBuilder: (c, anim, a2, child) =>
          FadeTransition(opacity: anim, child: child),
      transitionDuration: const Duration(milliseconds: 200),
    ),
  );
}

class ImageGalleryWidget extends StatefulWidget {
  const ImageGalleryWidget({
    super.key,
    required this.images,
    this.focusIndex = 0,
    this.heroTag,
    this.onDownload,
    this.actions,
  });

  final List<String> images;
  final int focusIndex;
  final String? heroTag;
  final Function(String url)? onDownload;
  final List<Widget>? actions;

  @override
  State<ImageGalleryWidget> createState() => _ImageGalleryWidgetState();
}

class _ImageGalleryWidgetState extends State<ImageGalleryWidget> {
  late final PageController _pageController;
  late final ValueNotifier<int> _page;

  final slidePagekey = GlobalKey<ExtendedImageSlidePageState>();

  @override
  void initState() {
    _pageController = PageController(
      initialPage: widget.focusIndex,
    );
    _page = ValueNotifier(widget.focusIndex);
    super.initState();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _page.dispose();
    super.dispose();
  }

  List<String> get images => widget.images;

  /// The page [PageView] reports as current (it switches once a swipe passes
  /// halfway), kept in range for indexing [images].
  int get _currentPage => _page.value.clamp(0, images.length - 1);

  @override
  Widget build(BuildContext context) {
    final pageCount = images.length;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.transparent,
      body: ExtendedImageSlidePage(
        key: slidePagekey,
        slideAxis: SlideAxis.both,
        slideType: SlideType.onlyImage,
        slidePageBackgroundHandler: (offset, pageSize) {
          return defaultSlidePageBackgroundHandler(
            offset: offset,
            pageSize: pageSize,
            color: Colors.black,
            pageGestureAxis: SlideAxis.both,
          );
        },
        child: Stack(
          children: [
            Column(
              children: [
                Expanded(
                  child: SafeArea(
                    child: PageView.builder(
                      itemCount: pageCount,
                      controller: _pageController,
                      onPageChanged: (page) => _page.value = page,
                      itemBuilder: (context, index) {
                        final image = ImageZoom(
                          url: images[index],
                        );
                        if (widget.heroTag.isNotNullOrEmpty) {
                          return HeroWidget(
                            tag: widget.heroTag!,
                            slideType: SlideType.wholePage,
                            slidePagekey: slidePagekey,
                            child: image,
                          );
                        }
                        return image;
                      },
                    ),
                  ),
                ),
              ],
            ),
            if (pageCount > 1)
              Positioned(
                bottom: max(MediaQuery.of(context).padding.bottom, 16),
                right: 0,
                left: 0,
                child: Container(
                  decoration: const BoxDecoration(
                    boxShadow: [
                      BoxShadow(blurRadius: 4, color: Colors.black12),
                    ],
                  ),
                  // No onTap: tappable dots wrap each dot in a legacy-Material
                  // InkWell, which needs a legacy Material ancestor.
                  child: ValueListenableBuilder<int>(
                    valueListenable: _page,
                    builder: (context, _, _) => DotsIndicator(
                      dotsCount: pageCount,
                      position: _currentPage.toDouble(),
                      decorator: const DotsDecorator(
                        color: Colors.grey,
                        activeColor: Colors.white,
                        size: Size(8, 8),
                        activeSize: Size(8, 8),
                      ),
                    ),
                  ),
                ),
              ),
            Positioned(
              top: MediaQuery.of(context).padding.top,
              right: 0,
              child: Row(
                children: [
                  ...?widget.actions,
                  if (widget.onDownload != null && pageCount > 0)
                    IconButton(
                      onPressed: () => widget.onDownload!(
                        images[_currentPage],
                      ),
                      icon: const Icon(
                        Icons.save_alt_outlined,
                        color: Colors.white,
                      ),
                    ),
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(
                      Icons.close_rounded,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
