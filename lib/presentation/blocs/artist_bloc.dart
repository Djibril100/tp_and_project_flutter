import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:opendatamusic/domain/usecases/get_artists_usecase.dart';
import 'package:opendatamusic/presentation/blocs/artist_event.dart';
import 'package:opendatamusic/presentation/blocs/artist_state.dart';


//  BLoC qui gère les événements et émet les états correspondants
class ArtistBloc extends Bloc<ArtistEvent, ArtistState> {
  final GetArtistsUseCase getArtistsUseCase;

  ArtistBloc(this.getArtistsUseCase) : super(ArtistInitial()) {
    on<FetchArtistsEvent>((event, emit) async {
      print("Événement reçu : FetchArtistsEvent");

      emit(ArtistLoading());

      final result = await getArtistsUseCase();

      result.fold(
        (failure) {
          print("Échec du chargement des artistes : $failure");
          emit(ArtistError("Impossible de charger les artistes"));
        },
        (artists) {
          print("Chargement réussi, ${artists.length} artistes trouvés.");
          emit(ArtistLoaded(artists));
        },
      );
    });
  }
}
