import 'package:equatable/equatable.dart';
import 'package:opendatamusic/core/domain/entities/artist.dart';

/// Classe abstraite pour définir les états possibles du BLoC
abstract class ArtistState extends Equatable {
  const ArtistState();

  @override
  List<Object> get props => [];
}

/// État initial
class ArtistInitial extends ArtistState {}

/// État de chargement
class ArtistLoading extends ArtistState {}

/// État de succès (liste des artistes chargée)
class ArtistLoaded extends ArtistState {
  final List<Artist> artists;

  const ArtistLoaded(this.artists);

  @override
  List<Object> get props => [artists];
}

/// État d'erreur
class ArtistError extends ArtistState {
  final String message;

  const ArtistError(this.message);

  @override
  List<Object> get props => [message];
}
