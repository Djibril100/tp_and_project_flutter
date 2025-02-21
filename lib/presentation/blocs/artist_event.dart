//  Classe abstraite pour tous les événements liés aux artistes
import 'package:equatable/equatable.dart';

abstract class ArtistEvent extends Equatable {
  const ArtistEvent();

  @override
  List<Object> get props => [];
}

// Événement pour récupérer la liste des artistes
class FetchArtistsEvent extends ArtistEvent {
  const FetchArtistsEvent();
}
