import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:opendatamusic/core/domain/entities/artist.dart';
import 'package:opendatamusic/core/domain/usecases/get_artists_usecase.dart';
import 'package:opendatamusic/core/presentation/blocs/artist_event.dart';
import 'package:opendatamusic/core/presentation/blocs/artist_state.dart';

/*abstract class ArtistState {}

class ArtistInitial extends ArtistState {}

class ArtistLoading extends ArtistState {}

class ArtistLoaded extends ArtistState {
  final List<Artist> artists;
  ArtistLoaded(this.artists);
}

class ArtistError extends ArtistState {
  final String message;
  ArtistError(this.message);
}

class ArtistBloc extends Cubit<ArtistState> {
  final GetArtistsUseCase getArtistsUseCase;

  ArtistBloc(this.getArtistsUseCase) : super(ArtistInitial());

  Future<void> fetchArtists() async {
    emit(ArtistLoading());
    final result = await getArtistsUseCase();
    result.fold(
      (error) => emit(ArtistError(error)),
      (artists) => emit(ArtistLoaded(artists)),
    );
  }
}*/

//  BLoC qui gère les événements et émet les états correspondants
class ArtistBloc extends Bloc<ArtistEvent, ArtistState> {
  final GetArtistsUseCase getArtistsUseCase;

  ArtistBloc(this.getArtistsUseCase) : super(ArtistInitial()) {
    on<FetchArtistsEvent>((event, emit) async {
      print("📢 Événement reçu : FetchArtistsEvent");

      emit(ArtistLoading());

      final result = await getArtistsUseCase();

      result.fold(
        (failure) {
          print("❌ Échec du chargement des artistes : $failure");
          emit(ArtistError("Impossible de charger les artistes"));
        },
        (artists) {
          print("✅ Chargement réussi, ${artists.length} artistes trouvés.");
          emit(ArtistLoaded(artists));
        },
      );
    });
  }
}
