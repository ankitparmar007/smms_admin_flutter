enum FamilyRelationEnum {
  self(1, 'Self'),
  wife(2, 'Wife'),
  daughter(3, 'Daughter'),
  son(4, 'Son'),
  daughterInLaw(5, 'Daughter In Law'),
  grandDaughter(6, 'Grand Daughter'),
  grandSon(7, 'Grand Son'),
  grandDaughterInLaw(8, 'Grand Daughter In Law'),
  greatGrandDaughter(9, 'Great Grand Daughter'),
  greatGrandSon(10, 'Great Grand Son');

  final int id;
  final String label;

  const FamilyRelationEnum(this.id, this.label);

  static FamilyRelationEnum fromId(int id) {
    return FamilyRelationEnum.values.firstWhere(
      (e) => e.id == id,
      orElse: () => FamilyRelationEnum.self,
    );
  }
}
