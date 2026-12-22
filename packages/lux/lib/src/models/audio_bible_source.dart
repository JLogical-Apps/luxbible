sealed class AudioBibleSource {
  const factory AudioBibleSource.hosted() = HostedAudioBibleSource;
  const factory AudioBibleSource.youVersion({required String stableId}) = YouVersionAudioBibleSource;
}

class HostedAudioBibleSource implements AudioBibleSource {
  const HostedAudioBibleSource();
}

class YouVersionAudioBibleSource implements AudioBibleSource {
  // Recording ids change between responses, so a recording is only identifiable by its stable id.
  final String stableId;

  const YouVersionAudioBibleSource({required this.stableId});
}
