import 'dart:async';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:learnify_project03/core/extensions/string_extensions.dart';
import 'package:learnify_project03/core/utils/core_utils.dart';
import 'package:learnify_project03/src/course/features/videos/presentation/views/video_player_view.dart';

class VideoUtils {
  const VideoUtils._(); // Private constructor to prevent instantiation

  /// Opens the given [videoURL] using the correct method:
  /// - YouTube links are opened externally via browser/app
  /// - Other links navigate to the internal video player
  static Future<void> playVideo(BuildContext context, String videoURL) async {
    if (videoURL.isYoutubeVideo) {
      final uri = Uri.parse(videoURL);
      if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
        CoreUtils.showSnackBar(context, 'Could not launch $videoURL');
      }
    } else {
      // Play using internal player (e.g., for direct MP4 links)
      Navigator.of(
        context,
      ).pushNamed(VideoPlayerView.routeName, arguments: videoURL);
    }
  }
}
/*class VideoUtils {
  const VideoUtils._();
}
import 'dart:async';

import 'package:learnify_project03/core/extensions/string_extensions.dart';
import 'package:learnify_project03/core/utils/core_utils.dart';
import 'package:learnify_project03/src/course/features/videos/data/models/video_model.dart';
import 'package:learnify_project03/src/course/features/videos/domain/entities/video.dart';
import 'package:learnify_project03/src/course/features/videos/presentation/views/video_player_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:youtube_metadata/youtube.dart';

class VideoUtils {
  const VideoUtils._();

  static Future<Video?> getVideoFromYT(
    BuildContext context, {
    required String url,
  }) async {
    void showSnack(String message) => CoreUtils.showSnackBar(context, message);
    try {
      final metadata = await YoutubeMetaData.getData(url);
      if (metadata.thumbnailUrl == null ||
          metadata.title == null ||
          metadata.authorName == null) {
        final missingData = <String>[];
        if (metadata.thumbnailUrl == null) missingData.add('Thumbnail');
        if (metadata.title == null) missingData.add('Title');
        if (metadata.authorName == null) missingData.add('AuthorName');
        var missingDataText =
            missingData
                .fold(
                  '',
                  (previousValue, element) => '$previousValue$element, ',
                )
                .trim();
        missingDataText = missingDataText.substring(
          0,
          missingDataText.length - 1,
        );
        final message =
            'Could not get video data. Please try again.\n'
            'The following data is missing: $missingDataText';
        showSnack(message);
        return null;
      }
      return VideoModel.empty().copyWith(
        thumbnail: metadata.thumbnailUrl,
        videoURL: url,
        title: metadata.title,
        tutor: metadata.authorName,
      );
    } catch (e) {
      showSnack('PLEASE TRY AGAIN\n$e');
      return null;
    }
  }

  static Future<void> playVideo(BuildContext context, String videoURL) async {
    final navigator = Navigator.of(context);
    if (videoURL.isYoutubeVideo) {
      if (!await launchUrl(
        Uri.parse(videoURL),
        mode: LaunchMode.externalApplication,
      )) {
        // ignore: use_build_context_synchronously
        CoreUtils.showSnackBar(context, 'Could not launch $videoURL');
      }
    } else {
      unawaited(
        navigator.pushNamed(VideoPlayerView.routeName, arguments: videoURL),
      );
    }
  }
}
*/