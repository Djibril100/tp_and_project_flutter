import 'package:opendatamusic/domain/entities/artist.dart';
import 'package:opendatamusic/domain/repositories/artist_repository.dart';
import 'package:dartz/dartz.dart';

class GetArtistsUseCase {
  final ArtistRepository repository;

  GetArtistsUseCase(this.repository);

  Future<Either<String, List<Artist>>> call() async {
    print("🎯 Exécution du UseCase : getArtists");
    final result = await repository.getArtists();
    print("📊 Résultat reçu : $result");
    return result;
  }
}
