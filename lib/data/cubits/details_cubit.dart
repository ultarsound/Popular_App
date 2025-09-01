import 'dart:developer';
import 'package:flutter_application_1/data/request/popular_request.dart';
import 'package:flutter_application_1/domain/models/popular_people_details_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'details_state.dart';

class DetailsCubit extends Cubit<DetailsState> {
  DetailsCubit() : super(DetailsInitial());

  static DetailsCubit get(context) => BlocProvider.of(context);
  PopularPeopleDetailsModel? popularPeopleDetailsModel =
      PopularPeopleDetailsModel();

  getDetails(num id) async {
    emit(DetailsLoading());
    var response = await PopularRequest.getPopularPeopleDetails(id);
    if (response != null) {
      log(response.biography.toString());
      popularPeopleDetailsModel = response;
      emit(DetailsSuccess());
    } else {
      emit(DetailsError());
    }
  }
}
