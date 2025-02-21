import 'package:opendatamusic/data/datasources/artist_remote_datasource.dart';
import 'package:opendatamusic/domain/entities/artist.dart';
import 'package:opendatamusic/domain/repositories/artist_repository.dart';
import 'package:dartz/dartz.dart';

class ArtistRepositoryImpl implements ArtistRepository {
  final ArtistRemoteDataSource remoteDataSource;

  ArtistRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<String, List<Artist>>> getArtists() async {
    try {
      final artists = await remoteDataSource.getArtists();
      return Right(artists);
    } catch (error) {
      return Left("Erreur de récupération des artistes");
    }
  }
}
