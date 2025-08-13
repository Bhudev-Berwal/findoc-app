import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:findoc_app/features/home/models/photo_model.dart';
import 'package:findoc_app/features/home/repositories/photo_repository.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final PhotoRepository _photoRepository;

  HomeBloc({required PhotoRepository photoRepository}) 
      : _photoRepository = photoRepository,
        super(const HomeState()) {
    on<FetchPhotos>(_onFetchPhotos);
  }

  Future<void> _onFetchPhotos(FetchPhotos event, Emitter<HomeState> emit) async {
    emit(state.copyWith(status: HomeStatus.loading));
    try {
      final photos = await _photoRepository.fetchPhotos();
      emit(state.copyWith(status: HomeStatus.loaded, photos: photos));
    } catch (e) {
      emit(state.copyWith(status: HomeStatus.error, errorMessage: e.toString()));
    }
  }
}