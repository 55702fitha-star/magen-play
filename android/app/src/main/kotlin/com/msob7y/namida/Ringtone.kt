package com.msob7y.namida

import android.content.ContentValues
import android.content.Context
import android.media.MediaExtractor
import android.media.MediaFormat
import android.media.MediaMuxer
import android.media.RingtoneManager
import android.net.Uri
import android.os.Build
import android.provider.MediaStore
import java.io.File
import java.io.FileInputStream
import java.io.IOException
import java.nio.ByteBuffer

public class RingtoneController {

  public fun getCurrentRingtone(context: Context, type: Int): String? {
    val defaultRingtoneUri = RingtoneManager.getActualDefaultRingtoneUri(context, type)
    return defaultRingtoneUri.path
  }

  public fun setAsRingtoneOrNotification(context: Context, k: File, type: Int): Exception? {
    try {
      val contentResolver = context.contentResolver
      val values =
          ContentValues().apply {
            put(MediaStore.MediaColumns.TITLE, k.name)
            put(MediaStore.MediaColumns.MIME_TYPE, "audio/mpeg")

            when (type) {
              RingtoneManager.TYPE_RINGTONE -> {
                put(MediaStore.Audio.Media.IS_RINGTONE, true)
                put(MediaStore.Audio.Media.IS_NOTIFICATION, false)
                put(MediaStore.Audio.Media.IS_ALARM, false)
              }
              RingtoneManager.TYPE_NOTIFICATION -> {
                put(MediaStore.Audio.Media.IS_RINGTONE, false)
                put(MediaStore.Audio.Media.IS_NOTIFICATION, true)
                put(MediaStore.Audio.Media.IS_ALARM, false)
              }
              RingtoneManager.TYPE_ALARM -> {
                put(MediaStore.Audio.Media.IS_RINGTONE, false)
                put(MediaStore.Audio.Media.IS_NOTIFICATION, false)
                put(MediaStore.Audio.Media.IS_ALARM, true)
              }
            }
          }

      if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
        val newUri: Uri? =
            contentResolver.insert(MediaStore.Audio.Media.EXTERNAL_CONTENT_URI, values)
        newUri?.let {
          try {
            contentResolver.openOutputStream(it)?.use { os ->
              FileInputStream(k).use { fileInputStream -> os.write(fileInputStream.readBytes()) }
            }
            RingtoneManager.setActualDefaultRingtoneUri(context, type, it)
            return null
          } catch (e: IOException) {
            return e
          } catch (e: Exception) {
            return e
          }
        }
      } else {
        values.put(MediaStore.MediaColumns.DATA, k.absolutePath)

        val uri: Uri? = MediaStore.Audio.Media.getContentUriForPath(k.absolutePath)
        if (uri == null) {
          return Exception(
              "uri is null for ${k.absolutePath} => MediaStore.Audio.Media.getContentUriForPath()"
          )
        }
        contentResolver.delete(uri, "${MediaStore.MediaColumns.DATA}=\"${k.absolutePath}\"", null)

        val newUri: Uri? = contentResolver.insert(uri, values)
        newUri?.let {
          RingtoneManager.setActualDefaultRingtoneUri(context, type, it)
          val finalUri: Uri? = MediaStore.Audio.Media.getContentUriForPath(k.absolutePath)
          if (finalUri == null) {
            return Exception(
                "finalUri is null for ${k.absolutePath} => MediaStore.Audio.Media.getContentUriForPath()"
            )
          }
          contentResolver.insert(finalUri, values)
          return null
        }
      }
      return null
    } catch (e: Exception) {
      return e
    }
  }

  /**
   * Extracts the audio track from a video file and sets it as the specified ringtone type.
   * This method uses MediaExtractor and MediaMuxer to extract the audio track from the video,
   * saves it as a separate audio file, and then sets it as the ringtone/notification/alarm.
   */
  public fun setVideoAsRingtone(context: Context, videoFile: File, type: Int): Exception? {
    try {
      // Extract audio from video
      val audioFile = extractAudioFromVideo(context, videoFile)
      if (audioFile == null) {
        return Exception("Failed to extract audio from video file")
      }

      // Set the extracted audio as ringtone
      return setAsRingtoneOrNotification(context, audioFile, type)
    } catch (e: Exception) {
      return e
    }
  }

  /**
   * Extracts the audio track from a video file using MediaExtractor and MediaMuxer.
   * Returns the extracted audio file, or null if extraction failed.
   */
  private fun extractAudioFromVideo(context: Context, videoFile: File): File? {
    var extractor: MediaExtractor? = null
    var muxer: MediaMuxer? = null

    try {
      extractor = MediaExtractor()
      extractor.setDataSource(videoFile.absolutePath)

      // Find the audio track
      var audioTrackIndex = -1
      var audioFormat: MediaFormat? = null
      for (i in 0 until extractor.trackCount) {
        val format = extractor.getTrackFormat(i)
        val mime = format.getString(MediaFormat.KEY_MIME)
        if (mime != null && mime.startsWith("audio/")) {
          audioTrackIndex = i
          audioFormat = format
          break
        }
      }

      if (audioTrackIndex == -1 || audioFormat == null) {
        return null
      }

      extractor.selectTrack(audioTrackIndex)

      // Create output file for extracted audio
      val outputDir = File(context.cacheDir, "video_ringtones")
      if (!outputDir.exists()) {
        outputDir.mkdirs()
      }
      val videoName = videoFile.nameWithoutExtension
      val outputFile = File(outputDir, "${videoName}_audio.mp3")

      // If file already exists, delete it
      if (outputFile.exists()) {
        outputFile.delete()
      }

      // Determine the output format based on the audio mime type
      val audioMime = audioFormat.getString(MediaFormat.KEY_MIME) ?: "audio/mpeg"
      val outputFormat = when {
        audioMime.contains("aac") -> MediaMuxer.OutputFormat.MUXER_OUTPUT_MPEG_4
        audioMime.contains("mp4") -> MediaMuxer.OutputFormat.MUXER_OUTPUT_MPEG_4
        audioMime.contains("3gpp") -> MediaMuxer.OutputFormat.MUXER_OUTPUT_3GPP
        audioMime.contains("amr") -> MediaMuxer.OutputFormat.MUXER_OUTPUT_3GPP
        audioMime.contains("webm") -> MediaMuxer.OutputFormat.MUXER_OUTPUT_WEBM
        audioMime.contains("ogg") -> MediaMuxer.OutputFormat.MUXER_OUTPUT_OGG
        else -> MediaMuxer.OutputFormat.MUXER_OUTPUT_MPEG_4
      }

      muxer = MediaMuxer(outputFile.absolutePath, outputFormat)
      val muxerTrackIndex = muxer.addTrack(audioFormat)
      muxer.start()

      // Copy audio samples from extractor to muxer
      val bufferSize = 256 * 1024 // 256KB buffer
      val buffer = ByteBuffer.allocate(bufferSize)
      val bufferInfo = MediaCodec.BufferInfo()

      while (true) {
        buffer.clear()
        val sampleSize = extractor.readSampleData(buffer, 0)
        if (sampleSize < 0) {
          break
        }

        bufferInfo.offset = 0
        bufferInfo.size = sampleSize
        bufferInfo.flags = extractor.sampleFlags
        bufferInfo.presentationTimeUs = extractor.sampleTime

        muxer.writeSampleData(muxerTrackIndex, buffer, bufferInfo)
        extractor.advance()
      }

      muxer.stop()
      return outputFile

    } catch (e: Exception) {
      return null
    } finally {
      try {
        extractor?.release()
      } catch (_: Exception) {}
      try {
        muxer?.release()
      } catch (_: Exception) {}
    }
  }
}
