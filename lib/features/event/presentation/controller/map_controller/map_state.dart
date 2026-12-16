// ignore_for_file: public_member_api_docs, sort_constructors_first
// import 'package:flutter_google_places_sdk/flutter_google_places_sdk.dart'
//     show AutocompletePrediction;
import 'package:flutter_google_places_hoc081098/google_maps_webservice_places.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

class MapState {
  final LatLng latLng;
  final AsyncValue<LatLng>? initialLatLng;

  final AsyncValue<SelectedPlace>? selectedPlace;
  final AsyncValue<List<Prediction>> predictions;

  /// "Use my location" action; `AsyncData(null)` means idle.
  final AsyncValue<LatLng?> currentLocation;

  /// The place of a Google Maps link (or `lat, lng`) pasted in the search;
  /// `AsyncData(null)` when the search holds no link.
  final AsyncValue<PastedPlace?> pastedPlace;

  MapState({
    required this.latLng,
    required this.initialLatLng,
    required this.selectedPlace,
    required this.predictions,
    this.currentLocation = const AsyncData(null),
    this.pastedPlace = const AsyncData(null),
  });

  factory MapState.init() => MapState(
    latLng: LatLng(25.2854473, 51.53103979999999),
    initialLatLng: null,
    predictions: AsyncData([]),
    selectedPlace: null,
  );

  MapState copyWith({
    LatLng? latLng,
    AsyncValue<LatLng>? initialLatLng,
    AsyncValue<SelectedPlace>? selectedPlace,
    AsyncValue<List<Prediction>>? predictions,
    AsyncValue<LatLng?>? currentLocation,
    AsyncValue<PastedPlace?>? pastedPlace,
  }) {
    return MapState(
      latLng: latLng ?? this.latLng,
      initialLatLng: initialLatLng ?? this.initialLatLng,
      selectedPlace: selectedPlace ?? this.selectedPlace,
      predictions: predictions ?? this.predictions,
      currentLocation: currentLocation ?? this.currentLocation,
      pastedPlace: pastedPlace ?? this.pastedPlace,
    );
  }
}

class SelectedPlace {
  final String placeId;
  final String mapLink;
  final String locationName;

  SelectedPlace({
    required this.placeId,
    required this.mapLink,
    required this.locationName,
  });
}

/// A point read from a pasted Google Maps link, with the name to show.
class PastedPlace {
  const PastedPlace({required this.latLng, required this.name});

  final LatLng latLng;
  final String name;
}
