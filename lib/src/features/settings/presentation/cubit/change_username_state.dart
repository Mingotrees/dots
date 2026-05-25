class ChangeUsernameState {
  final bool isSaving;
  final String? errorMessage;
  final bool didSave;

  const ChangeUsernameState({
    this.isSaving = false,
    this.errorMessage,
    this.didSave = false,
  });

  ChangeUsernameState copyWith({
    bool? isSaving,
    String? errorMessage,
    bool? didSave,
  }) {
    return ChangeUsernameState(
      isSaving: isSaving ?? this.isSaving,
      errorMessage: errorMessage,
      didSave: didSave ?? this.didSave,
    );
  }
}
