import 'package:opendatamusic/core/domain/entities/artist.dart';
import 'package:dartz/dartz.dart';

abstract class ArtistRepository {
  Future<Either<String, List<Artist>>> getArtists();
}
