// ============================================================
// domain/use_cases/get_donors.dart
// Use-case: retrieve donors, optionally filtered by blood group
// ============================================================

import '../../data/models/donor.dart';
import '../../data/repositories/donor_repository.dart';

class GetDonorsUseCase {
  final DonorRepository repository;
  GetDonorsUseCase(this.repository);

  List<DonorModel> execute({String? bloodGroupFilter}) {
    if (bloodGroupFilter != null && bloodGroupFilter.isNotEmpty) {
      return repository.filterByBloodGroup(bloodGroupFilter);
    }
    return repository.getAll();
  }
}

class AddDonorUseCase {
  final DonorRepository repository;
  AddDonorUseCase(this.repository);

  void execute(DonorModel donor) => repository.add(donor);
}
