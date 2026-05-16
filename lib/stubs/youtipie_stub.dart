// REMOVED: private dependency - stub file
// Original package: https://github.com/namidaco/youtipie (HTTP 404 - private)
// This file provides stub type definitions so the project compiles without the private package.
// All method bodies are no-ops / return defaults.

import 'dart:async';
import 'dart:io';

// ==================== Core Enums ====================

enum VideoPlayabiltyStatus {
  ok,
  unplayable,
  loginRequired,
  liveStream,
  error,
} // REMOVED: private dependency

enum ThumbnailType {
  video,
  channel,
  playlist,
} // REMOVED: private dependency

enum YoutiPieFeedType {
  videos,
  playlists,
  channels,
  shorts,
} // REMOVED: private dependency

enum StreamItemType {
  video,
  short,
} // REMOVED: private dependency

enum ChannelTabType {
  home,
  videos,
  shorts,
  live,
  playlists,
  community,
  about,
} // REMOVED: private dependency

enum YoutiPieCommentSort {
  topComments,
  newestFirst,
} // REMOVED: private dependency

enum YoutiPieNotificationType {
  video,
  post,
} // REMOVED: private dependency

enum YoutiPieSearchType {
  all,
  videos,
  channels,
  playlists,
} // REMOVED: private dependency

// ==================== Execute Details ====================

class ExecuteDetails {
  final bool forceRequest;
  final Duration? timeout;
  final CancelableOperation? cancelable;
  final bool shouldCache;
  final bool refreshIfExpired;

  const ExecuteDetails({
    this.forceRequest = false,
    this.timeout,
    this.cancelable,
    this.shouldCache = true,
    this.refreshIfExpired = false,
  }); // REMOVED: private dependency
}

class CancelableOperation {
  void cancel() {} // REMOVED: private dependency
  bool get isCanceled => false; // REMOVED: private dependency
}

// ==================== Cache Details ====================

class CacheDetails {
  final bool fromCache;
  final DateTime? cacheTime;
  final Duration? maxAge;

  const CacheDetails({
    this.fromCache = false,
    this.cacheTime,
    this.maxAge,
  }); // REMOVED: private dependency
}

// ==================== Items Sort ====================

class ItemsSort {
  final String sortBy;
  final bool descending;

  const ItemsSort({this.sortBy = '', this.descending = false}); // REMOVED: private dependency
}

// ==================== Map Serializable ====================

abstract class MapSerializable {
  Map<String, dynamic> toMap(); // REMOVED: private dependency
}

// ==================== Publish Time ====================

class PublishTime {
  final DateTime? date;
  final String? text;

  const PublishTime({this.date, this.text}); // REMOVED: private dependency
} // REMOVED: private dependency

// ==================== Thumbnail ====================

class Thumbnail {
  final String url;
  final int width;
  final int height;

  const Thumbnail({this.url = '', this.width = 0, this.height = 0}); // REMOVED: private dependency

  factory Thumbnail.fromMap(Map<String, dynamic> map) => Thumbnail(
        url: map['url'] ?? '',
        width: map['width'] ?? 0,
        height: map['height'] ?? 0,
      ); // REMOVED: private dependency

  Map<String, dynamic> toMap() => {'url': url, 'width': width, 'height': height}; // REMOVED: private dependency
}

// ==================== Stream Info Item ====================

class StreamInfoItem {
  final String id;
  final String title;
  final String channelName;
  final String channelId;
  final Duration? duration;
  final List<Thumbnail> thumbnails;
  final PublishTime? publishTime;
  final int viewCount;
  final bool isLive;
  final bool isUpcoming;
  final String description;

  const StreamInfoItem({
    this.id = '',
    this.title = '',
    this.channelName = '',
    this.channelId = '',
    this.duration,
    this.thumbnails = const [],
    this.publishTime,
    this.viewCount = 0,
    this.isLive = false,
    this.isUpcoming = false,
    this.description = '',
  }); // REMOVED: private dependency

  factory StreamInfoItem.fromMap(Map<String, dynamic> map) => const StreamInfoItem(); // REMOVED: private dependency

  Map<String, dynamic> toMap() => {}; // REMOVED: private dependency
}

class StreamInfoItemShort extends StreamInfoItem {
  const StreamInfoItemShort({
    super.id,
    super.title,
    super.channelName,
    super.channelId,
    super.duration,
    super.thumbnails,
    super.publishTime,
    super.viewCount,
  }); // REMOVED: private dependency
}

class StreamInfoItemNotification extends StreamInfoItem {
  final String? notificationText;
  final DateTime? notificationTime;

  const StreamInfoItemNotification({
    super.id,
    super.title,
    super.channelName,
    super.channelId,
    this.notificationText,
    this.notificationTime,
  }); // REMOVED: private dependency
}

// ==================== Stream / Audio / Video ====================

class AudioStream {
  final int itag;
  final String url;
  final int bitrate;
  final String mimeType;
  final String codec;
  final bool isWebm;
  final Duration? duration;
  final AudioTrackInfo? audioTrack;
  final CodecInfo codecInfo;

  const AudioStream({
    this.itag = 0,
    this.url = '',
    this.bitrate = 0,
    this.mimeType = '',
    this.codec = '',
    this.isWebm = false,
    this.duration,
    this.audioTrack,
    this.codecInfo = const CodecInfo(),
  }); // REMOVED: private dependency

  Uri? buildUrl() => url.isNotEmpty ? Uri.parse(url) : null; // REMOVED: private dependency

  factory AudioStream.fromMap(Map<String, dynamic> map) => const AudioStream(); // REMOVED: private dependency

  Map<String, dynamic> toMap() => {}; // REMOVED: private dependency
}

class VideoStream {
  final int itag;
  final String url;
  final int bitrate;
  final String mimeType;
  final String qualityLabel;
  final int width;
  final int height;
  final Duration? duration;
  final bool isWebm;
  final CodecInfo codecInfo;
  final int fps;

  const VideoStream({
    this.itag = 0,
    this.url = '',
    this.bitrate = 0,
    this.mimeType = '',
    this.qualityLabel = '',
    this.width = 0,
    this.height = 0,
    this.duration,
    this.isWebm = false,
    this.codecInfo = const CodecInfo(),
    this.fps = 0,
  }); // REMOVED: private dependency

  Uri? buildUrl() => url.isNotEmpty ? Uri.parse(url) : null; // REMOVED: private dependency

  factory VideoStream.fromMap(Map<String, dynamic> map) => const VideoStream(); // REMOVED: private dependency

  Map<String, dynamic> toMap() => {}; // REMOVED: private dependency
}

class AudioTrackInfo {
  final String? langCode;
  final bool? isDefault;

  const AudioTrackInfo({this.langCode, this.isDefault}); // REMOVED: private dependency
}

class CodecInfo {
  final String codec;
  final String container;

  const CodecInfo({this.codec = '', this.container = ''}); // REMOVED: private dependency

  bool isExperimentalCodec() => false; // REMOVED: private dependency
}

class VideoStreamInfo {
  final String id;
  final String title;
  final String channelName;
  final String channelId;
  final Duration? duration;
  final List<Thumbnail> thumbnails;
  final PublishTime? publishDate;
  final PublishTime? uploadDate;
  final String description;

  const VideoStreamInfo({
    this.id = '',
    this.title = '',
    this.channelName = '',
    this.channelId = '',
    this.duration,
    this.thumbnails = const [],
    this.publishDate,
    this.uploadDate,
    this.description = '',
  }); // REMOVED: private dependency

  Map<String, dynamic> toMap() => {}; // REMOVED: private dependency
}

class VideoStreamsResult {
  final List<VideoStream> videoStreams;
  final List<AudioStream> audioStreams;
  final List<VideoStream> mixedStreams;
  final VideoStreamInfo? info;
  final String? hlsManifestUrl;
  final String? dashManifestUrl;
  final VideoPlayability playability;
  final LoudnessDBData? loudnessDBData;
  final Duration? expiresIn;

  const VideoStreamsResult({
    this.videoStreams = const [],
    this.audioStreams = const [],
    this.mixedStreams = const [],
    this.info,
    this.hlsManifestUrl,
    this.dashManifestUrl,
    this.playability = const VideoPlayability(),
    this.loudnessDBData,
    this.expiresIn,
  }); // REMOVED: private dependency

  bool hasExpired() => true; // REMOVED: private dependency

  factory VideoStreamsResult.fromMap(Map<String, dynamic> map) => const VideoStreamsResult(); // REMOVED: private dependency

  Map<String, dynamic> toMap() => {}; // REMOVED: private dependency
}

class VideoPlayability {
  final VideoPlayabiltyStatus status;
  final String? reason;

  const VideoPlayability({this.status = VideoPlayabiltyStatus.ok, this.reason}); // REMOVED: private dependency
}

class LoudnessDBData {
  final double? loudnessDb;

  const LoudnessDBData({this.loudnessDb}); // REMOVED: private dependency
}

// ==================== Stream Segments ====================

class StreamSegments {
  final List<StreamSegment> segments;

  const StreamSegments({this.segments = const []}); // REMOVED: private dependency
}

class StreamSegment {
  final Duration startTime;
  final String? title;
  final List<Thumbnail> thumbnails;

  const StreamSegment({this.startTime = Duration.zero, this.title, this.thumbnails = const []}); // REMOVED: private dependency
}

// ==================== Video Heat Map ====================

class VideoHeatMap {
  final List<double> values;

  const VideoHeatMap({this.values = const []}); // REMOVED: private dependency
}

// ==================== Endscreens ====================

class EndscreenItemBase {
  final String title;
  final String url;
  final List<Thumbnail> thumbnails;

  const EndscreenItemBase({this.title = '', this.url = '', this.thumbnails = const []}); // REMOVED: private dependency
}

// ==================== Video Result ====================

class YoutiPieVideoPageResult {
  final VideoStreamsResult? streamsResult;
  final StreamInfoItem? streamInfoItem;
  final YoutiPieDescription? description;
  final List<StreamInfoItem> relatedVideos;
  final List<StreamSegment> segments;
  final YoutiPieVideoInfo? videoInfo;
  final ChannelInfo? channelInfo;

  const YoutiPieVideoPageResult({
    this.streamsResult,
    this.streamInfoItem,
    this.description,
    this.relatedVideos = const [],
    this.segments = const [],
    this.videoInfo,
    this.channelInfo,
  }); // REMOVED: private dependency

  Map<String, dynamic> toMap() => {}; // REMOVED: private dependency
}

class MissingVideoInfo {
  final String id;
  final String? reason;
  final VideoPlayabiltyStatus status;

  const MissingVideoInfo({this.id = '', this.reason, this.status = VideoPlayabiltyStatus.error}); // REMOVED: private dependency

  Map<String, dynamic> toMap() => {}; // REMOVED: private dependency
}

class VideoResult {
  final YoutiPieVideoPageResult? pageResult;
  final VideoStreamsResult? streamsResult;
  final MissingVideoInfo? missingInfo;

  const VideoResult({this.pageResult, this.streamsResult, this.missingInfo}); // REMOVED: private dependency
}

// ==================== YoutiPie Description ====================

class YoutiPieDescription {
  final String text;
  final List<YoutiPieDescriptionSegment> segments;

  const YoutiPieDescription({this.text = '', this.segments = const []}); // REMOVED: private dependency
}

class YoutiPieDescriptionSegment {
  final String text;
  final String? url;

  const YoutiPieDescriptionSegment({this.text = '', this.url}); // REMOVED: private dependency
}

// ==================== Video Info ====================

class YoutiPieVideoInfo {
  final String id;
  final String title;
  final String channelName;
  final String channelId;
  final Duration? duration;
  final List<Thumbnail> thumbnails;
  final PublishTime? publishedAt;
  final int viewsCount;
  final String? viewCountTextShort;
  final String? viewCountTextLong;
  final YoutiPieDescription? description;
  final YoutiPieVideoEngagement? engagement;
  final int? durSeconds;
  final String? keywords;

  const YoutiPieVideoInfo({
    this.id = '',
    this.title = '',
    this.channelName = '',
    this.channelId = '',
    this.duration,
    this.thumbnails = const [],
    this.publishedAt,
    this.viewsCount = 0,
    this.viewCountTextShort,
    this.viewCountTextLong,
    this.description,
    this.engagement,
    this.durSeconds,
    this.keywords,
  }); // REMOVED: private dependency

  String? buildUrl() => id.isNotEmpty ? 'https://www.youtube.com/watch?v=$id' : null; // REMOVED: private dependency
}

class YoutiPieVideoEngagement {
  final int likesCount;
  final YoutiPieLikeStatus likeStatus;

  const YoutiPieVideoEngagement({
    this.likesCount = 0,
    this.likeStatus = YoutiPieLikeStatus.unknown,
  }); // REMOVED: private dependency
}

enum YoutiPieLikeStatus {
  unknown,
  liked,
  disliked,
  none,
} // REMOVED: private dependency

// ==================== YoutiPie Feed Types ====================

class YtFeedBase {
  final String id;
  final String title;

  const YtFeedBase({this.id = '', this.title = ''}); // REMOVED: private dependency
}

class PlaylistBasicInfo {
  final String id;
  final String title;
  final String channelName;
  final String channelId;
  final int videoCount;
  final List<Thumbnail> thumbnails;

  const PlaylistBasicInfo({
    this.id = '',
    this.title = '',
    this.channelName = '',
    this.channelId = '',
    this.videoCount = 0,
    this.thumbnails = const [],
  }); // REMOVED: private dependency
}

class PlaylistInfoItem extends PlaylistBasicInfo {
  final List<StreamInfoItem> videos;

  const PlaylistInfoItem({
    super.id,
    super.title,
    super.channelName,
    super.channelId,
    super.videoCount,
    super.thumbnails,
    this.videos = const [],
  }); // REMOVED: private dependency
}

class PlaylistInfoItemUser extends PlaylistInfoItem {
  final bool isPrivate;

  const PlaylistInfoItemUser({
    super.id,
    super.title,
    super.channelName,
    super.channelId,
    super.videoCount,
    super.thumbnails,
    this.isPrivate = false,
  }); // REMOVED: private dependency
}

class ChannelInfoItem {
  final String id;
  final String name;
  final List<Thumbnail> thumbnails;
  final String? description;
  final int? subscriberCount;
  final bool isVerified;

  const ChannelInfoItem({
    this.id = '',
    this.name = '',
    this.thumbnails = const [],
    this.description,
    this.subscriberCount,
    this.isVerified = false,
  }); // REMOVED: private dependency
}

// ==================== Channel Types ====================

class ChannelInfo {
  final String id;
  final String name;
  final List<Thumbnail> thumbnails;
  final String? description;
  final int? subscriberCount;
  final bool isVerified;

  const ChannelInfo({
    this.id = '',
    this.name = '',
    this.thumbnails = const [],
    this.description,
    this.subscriberCount,
    this.isVerified = false,
  }); // REMOVED: private dependency
}

class ChannelPageResult {
  final ChannelInfo info;
  final List<ChannelTab> tabs;
  final List<StreamInfoItem> videos;
  final List<ChannelInfoItem> relatedChannels;

  const ChannelPageResult({
    this.info = const ChannelInfo(),
    this.tabs = const [],
    this.videos = const [],
    this.relatedChannels = const [],
  }); // REMOVED: private dependency

  Map<String, dynamic> toMap() => {}; // REMOVED: private dependency
}

class ChannelTab {
  final String title;
  final ChannelTabType type;
  final String? tabId;

  const ChannelTab({this.title = '', this.type = ChannelTabType.home, this.tabId}); // REMOVED: private dependency
}

class ChannelTabResult {
  final List<StreamInfoItem> videos;
  final List<PlaylistInfoItem> playlists;
  final List<ChannelInfoItem> channels;

  const ChannelTabResult({
    this.videos = const [],
    this.playlists = const [],
    this.channels = const [],
  }); // REMOVED: private dependency
}

class ChannelPageAbout {
  final String? description;
  final String? country;
  final int? viewCount;
  final DateTime? joinDate;
  final List<ChannelAboutLink> links;

  const ChannelPageAbout({
    this.description,
    this.country,
    this.viewCount,
    this.joinDate,
    this.links = const [],
  }); // REMOVED: private dependency
}

class ChannelAboutLink {
  final String title;
  final String url;

  const ChannelAboutLink({this.title = '', this.url = ''}); // REMOVED: private dependency
}

class ChannelHomeSection {
  final String? title;
  final List<StreamInfoItem> videos;
  final List<PlaylistInfoItem> playlists;
  final List<ChannelInfoItem> channels;

  const ChannelHomeSection({
    this.title,
    this.videos = const [],
    this.playlists = const [],
    this.channels = const [],
  }); // REMOVED: private dependency
}

// ==================== Result Wrappers ====================

abstract class ListWrapperBase<T> {
  List<T> get items;
  String? get continuationToken;
  bool get hasMore => continuationToken != null;
} // REMOVED: private dependency

class PlaylistResult extends ListWrapperBase<StreamInfoItem> {
  @override
  final List<StreamInfoItem> items;
  @override
  final String? continuationToken;
  final PlaylistBasicInfo? info;

  PlaylistResult({this.items = const [], this.continuationToken, this.info}); // REMOVED: private dependency
}

class PlaylistMixResult extends ListWrapperBase<StreamInfoItem> {
  @override
  final List<StreamInfoItem> items;
  @override
  final String? continuationToken;

  PlaylistMixResult({this.items = const [], this.continuationToken}); // REMOVED: private dependency
}

class PlaylistResultBase extends ListWrapperBase<StreamInfoItem> {
  @override
  final List<StreamInfoItem> items;
  @override
  final String? continuationToken;
  final PlaylistBasicInfo? info;

  PlaylistResultBase({this.items = const [], this.continuationToken, this.info}); // REMOVED: private dependency
}

class PlaylistUserResult extends ListWrapperBase<StreamInfoItem> {
  @override
  final List<StreamInfoItem> items;
  @override
  final String? continuationToken;
  final PlaylistInfoItemUser? info;

  PlaylistUserResult({this.items = const [], this.continuationToken, this.info}); // REMOVED: private dependency
}

class FeedResult extends ListWrapperBase<StreamInfoItem> {
  @override
  final List<StreamInfoItem> items;
  @override
  final String? continuationToken;

  FeedResult({this.items = const [], this.continuationToken}); // REMOVED: private dependency
}

class SearchResult extends ListWrapperBase<dynamic> {
  @override
  final List<dynamic> items;
  @override
  final String? continuationToken;
  final List<StreamInfoItem> videos;
  final List<ChannelInfoItem> channels;
  final List<PlaylistInfoItem> playlists;

  SearchResult({
    this.items = const [],
    this.continuationToken,
    this.videos = const [],
    this.channels = const [],
    this.playlists = const [],
  }); // REMOVED: private dependency
}

class CommentResult extends ListWrapperBase<CommentInfoItem> {
  @override
  final List<CommentInfoItem> items;
  @override
  final String? continuationToken;

  CommentResult({this.items = const [], this.continuationToken}); // REMOVED: private dependency
}

class CommentReplyResult extends ListWrapperBase<CommentInfoItem> {
  @override
  final List<CommentInfoItem> items;
  @override
  final String? continuationToken;

  CommentReplyResult({this.items = const [], this.continuationToken}); // REMOVED: private dependency
}

class HistoryResult extends ListWrapperBase<StreamInfoItem> {
  @override
  final List<StreamInfoItem> items;
  @override
  final String? continuationToken;

  HistoryResult({this.items = const [], this.continuationToken}); // REMOVED: private dependency
}

class RelatedVideosResult extends ListWrapperBase<StreamInfoItem> {
  @override
  final List<StreamInfoItem> items;
  @override
  final String? continuationToken;

  RelatedVideosResult({this.items = const [], this.continuationToken}); // REMOVED: private dependency
}

class NotificationResult extends ListWrapperBase<StreamInfoItemNotification> {
  @override
  final List<StreamInfoItemNotification> items;
  @override
  final String? continuationToken;

  NotificationResult({this.items = const [], this.continuationToken}); // REMOVED: private dependency
}

class ChannelUserResult extends ListWrapperBase<ChannelInfoItem> {
  @override
  final List<ChannelInfoItem> items;
  @override
  final String? continuationToken;

  ChannelUserResult({this.items = const [], this.continuationToken}); // REMOVED: private dependency
}

class UserChannelsAllVideosResult extends ListWrapperBase<StreamInfoItem> {
  @override
  final List<StreamInfoItem> items;
  @override
  final String? continuationToken;

  UserChannelsAllVideosResult({this.items = const [], this.continuationToken}); // REMOVED: private dependency
}

// ==================== Comments ====================

class CommentInfoItemBase {
  final String commentId;
  final String text;
  final String authorName;
  final String authorChannelId;
  final List<Thumbnail> authorThumbnails;
  final int likeCount;
  final bool isCreatorHeart;
  final PublishTime? publishTime;

  const CommentInfoItemBase({
    this.commentId = '',
    this.text = '',
    this.authorName = '',
    this.authorChannelId = '',
    this.authorThumbnails = const [],
    this.likeCount = 0,
    this.isCreatorHeart = false,
    this.publishTime,
  }); // REMOVED: private dependency
}

class CommentInfoItem extends CommentInfoItemBase {
  final int replyCount;
  final String? continuationToken;

  const CommentInfoItem({
    super.commentId,
    super.text,
    super.authorName,
    super.authorChannelId,
    super.authorThumbnails,
    super.likeCount,
    super.isCreatorHeart,
    super.publishTime,
    this.replyCount = 0,
    this.continuationToken,
  }); // REMOVED: private dependency
}

// ==================== Search ====================

class SearchSuggestionInfo {
  final List<String> suggestions;
  final String? query;

  const SearchSuggestionInfo({this.suggestions = const [], this.query}); // REMOVED: private dependency
}

// ==================== Related Videos Request Params ====================

class RelatedVideosRequestParams {
  final String videoId;

  const RelatedVideosRequestParams({this.videoId = ''}); // REMOVED: private dependency
}

// ==================== Playlist For Video ====================

class PlaylistForVideo {
  final String playlistId;
  final int? index;
  final String? videoId;

  const PlaylistForVideo({this.playlistId = '', this.index, this.videoId}); // REMOVED: private dependency
}

// ==================== Sponsorblock ====================

class SponsorblockSegment {
  final String category;
  final Duration startTime;
  final Duration endTime;
  final String? uuid;

  const SponsorblockSegment({
    this.category = '',
    this.startTime = Duration.zero,
    this.endTime = Duration.zero,
    this.uuid,
  }); // REMOVED: private dependency
}

class SponsorblockSegmentsResult {
  final List<SponsorblockSegment> segments;

  const SponsorblockSegmentsResult({this.segments = const []}); // REMOVED: private dependency
}

// ==================== History Chunk ====================

class HistoryChunk {
  final DateTime date;
  final List<StreamInfoItem> videos;

  const HistoryChunk({required this.date, this.videos = const []}); // REMOVED: private dependency
}

// ==================== Extensions ====================

extension ThumbnailPickerExt on List<Thumbnail> {
  Thumbnail? get best => isEmpty ? null : last; // REMOVED: private dependency
  Thumbnail? get worst => isEmpty ? null : first; // REMOVED: private dependency
}

extension StreamInfoItemExt on StreamInfoItem {
  String get thumbnailUrl => thumbnails.isEmpty ? '' : thumbnails.best?.url ?? ''; // REMOVED: private dependency
}

// ==================== URL Utils ====================

class NamidaLinkUtils {
  static String? extractYoutubeId(String text) => null; // REMOVED: private dependency
  static String? extractPlaylistId(String url) => null; // REMOVED: private dependency
}

// ==================== HTTP ====================

class YoutiPieHttpClient {
  static Future<void> initialize() async {} // REMOVED: private dependency
  static void setProxy(String? proxy) {} // REMOVED: private dependency
}

// ==================== YoutiPie Main Class ====================

class ActiveAccountDetails {
  final String? id;
  final String? name;
  final List<Thumbnail>? thumbnails;

  const ActiveAccountDetails({this.id, this.name, this.thumbnails}); // REMOVED: private dependency
}

class YoutiPie {
  static final activeAccountDetails = Rxn<ActiveAccountDetails>(); // REMOVED: private dependency

  static Future<void> initialize({
    required String dataDirectory,
    required String sensitiveDataDirectory,
    bool checkJSPlayer = true,
    bool Function()? checkHasConnectionCallback,
    Completer<void>? syncItemsCompleter,
    Completer<void>? accountCompleter,
  }) async {} // REMOVED: private dependency

  static void dispose() {} // REMOVED: private dependency
  static void setLogs(dynamic logger) {} // REMOVED: private dependency

  static final playlist = _YoutiPiePlaylistController(); // REMOVED: private dependency
  static final userplaylist = _YoutiPieUserPlaylistController(); // REMOVED: private dependency
  static final userchannel = _YoutiPieUserChannelController(); // REMOVED: private dependency
  static final comment = _YoutiPieCommentController(); // REMOVED: private dependency
  static final commentAction = _YoutiPieCommentActionController(); // REMOVED: private dependency
  static final notificationsAction = _YoutiPieNotificationsActionController(); // REMOVED: private dependency
  static final feed = _YoutiPieFeedController(); // REMOVED: private dependency
  static final sponsorblock = _YoutiPieSponsorblockController(); // REMOVED: private dependency
  static final returnyoutubedislike = _YoutiPieRYDController(); // REMOVED: private dependency
  static final potoken = _YoutiPiePoTokenController(); // REMOVED: private dependency
  static final memoryCache = _YoutiPieMemoryCache(); // REMOVED: private dependency
}

// ==================== Stub Controllers ====================

class _YoutiPiePlaylistController {
  Future<PlaylistResult?> fetchPlaylist({required String playlistId, ExecuteDetails? details}) async => null; // REMOVED: private dependency
  Future<PlaylistResult?> fetchPlaylistCache(String playlistId) async => null; // REMOVED: private dependency
}

class _YoutiPieUserPlaylistController {
  Future<PlaylistUserResult?> fetchUserPlaylist({required String playlistId, ExecuteDetails? details}) async => null; // REMOVED: private dependency
  Future<PlaylistUserResult?> fetchUserPlaylistCache(String playlistId) async => null; // REMOVED: private dependency
}

class _YoutiPieUserChannelController {
  Future<ChannelUserResult?> fetchUserChannels({ExecuteDetails? details}) async => null; // REMOVED: private dependency
  Future<ChannelUserResult?> fetchUserChannelsCache() async => null; // REMOVED: private dependency
}

class _YoutiPieCommentController {
  Future<CommentResult?> fetchComments({required String videoId, YoutiPieCommentSort? sort, ExecuteDetails? details}) async => null; // REMOVED: private dependency
  Future<CommentReplyResult?> fetchCommentReplies({required String commentId, String? continuationToken, ExecuteDetails? details}) async => null; // REMOVED: private dependency
}

class _YoutiPieCommentActionController {
  Future<bool> likeComment({required String commentId, required bool like}) async => false; // REMOVED: private dependency
}

class _YoutiPieNotificationsActionController {
  Future<bool> markAsRead({required String notificationId}) async => false; // REMOVED: private dependency
}

class _YoutiPieFeedController {
  Future<FeedResult?> fetchFeed({ExecuteDetails? details}) async => null; // REMOVED: private dependency
}

class _YoutiPieSponsorblockController {
  Future<SponsorblockSegmentsResult?> fetchSegments({required String videoId, ExecuteDetails? details}) async => null; // REMOVED: private dependency
  Future<SponsorblockSegmentsResult?> fetchSegmentsCache(String videoId) async => null; // REMOVED: private dependency
}

class _YoutiPieRYDController {
  Future<int?> getDislikes({required String videoId}) async => null; // REMOVED: private dependency
}

class _YoutiPiePoTokenController {
  Future<String?> getPoToken() async => null; // REMOVED: private dependency
}

class _YoutiPieMemoryCache {
  void clear() {} // REMOVED: private dependency
}

// ==================== Account Manager ====================

class YoutiPieAccountManager {
  static final isLoggedIn = false.obs; // REMOVED: private dependency
  static Future<bool> login() async => false; // REMOVED: private dependency
  static Future<void> logout() async {} // REMOVED: private dependency
}

// ==================== Rxn helper ====================

class Rxn<T> {
  T? value;
  Rxn([T? v]) : value = v;
  T? get valueR => value;
  void addListener(void Function() fn) {}
  void removeListener(void Function() fn) {}
}
