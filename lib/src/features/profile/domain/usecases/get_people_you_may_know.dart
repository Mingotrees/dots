import '../entities/suggested_user.dart';
import '../repositories/profile_repository.dart';

class GetPeopleYouMayKnow {
  final ProfileRepository repository;
  GetPeopleYouMayKnow(this.repository);
  Future<List<SuggestedUser>> call() {
    return repository.getPeopleYouMayKnow();
  }
}
