class Beer < ApplicationRecord
  belongs_to :brewery

  enum style: {
    # Lagers
    american_light_lager: 0,
    american_lager: 1,
    american_amber_lager: 2,
    vienna_lager: 3,
    helles_lager: 4,
    marzen_oktoberfest: 5,
    festbier: 6,
    dortmunder_export: 7,
    pilsner_german: 8,
    pilsner_czech: 9,
    italian_pilsner: 10,
    schwarzbier: 11,
    bock: 12,
    doppelbock: 13,
    baltic_porter: 14,
    mexican_lager: 15,

    # Hybrids / ales often grouped with lagers
    cream_ale: 20,
    kolsch: 21,
    california_common: 22,
    altbier: 23,

    # American ales
    american_blonde_ale: 30,
    american_pale_ale: 31,
    american_amber_ale: 32,
    american_brown_ale: 33,
    american_wheat_ale: 34,
    american_porter: 35,
    american_stout: 36,
    oatmeal_stout: 37,
    milk_sweet_stout: 38,
    imperial_stout: 39,
    barleywine_american: 40,

    # IPA family
    ipa_american: 50,
    ipa_hazy_juicy: 51,
    ipa_west_coast: 52,   # added as a distinct style by BA in recent years
    session_ipa: 53,
    double_ipa: 54,
    black_ipa: 55,
    red_ipa: 56,

    # British & Irish
    english_bitter: 60,
    esb_strong_bitter: 61,
    english_pale_ale: 62,
    english_brown_ale: 63,
    english_porter: 64,
    barleywine_english: 65,
    irish_red_ale: 66,
    irish_dry_stout: 67,
    scottish_ale: 68,
    scotch_ale_wee_heavy: 69,

    # Belgian
    belgian_witbier: 70,
    belgian_blonde: 71,
    belgian_dubbel: 72,
    belgian_tripel: 73,
    belgian_golden_strong: 74,
    belgian_dark_strong: 75,
    saison: 76,
    biere_de_garde: 77,
    grisette: 78,

    # Wheat / German ales
    hefeweizen: 80,
    kristallweizen: 81,
    dunkelweizen: 82,
    weizenbock: 83,

    # Sours & mixed fermentation
    berliner_weisse: 90,
    gose: 91,
    flanders_red_ale: 92,
    oud_bruin: 93,
    lambic: 94,
    gueuze: 95,
    american_sour_ale: 96,

    # Specialty / adjunct
    fruit_beer: 100,
    spice_herb_vegetable_beer: 101,
    specialty_beer: 102,

    # Ciders
    cider: 103,
   
    #basics
    lager: 104,
    ale: 105,
    stout: 106,
    porter: 107,
    pilsner: 108,
    wheat: 109,
    sour: 110,
    ipa: 111,
    pale_ale: 112,
    brown_ale: 113,
    belgian: 114,
    non_alcoholic: 115,
    other: 116,
    wine: 117,
    mead: 118
  }

  validates :name,  presence: true
  validates :style, presence: true

  validates :abv, numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 100 }, allow_nil: true
  validates :ibu, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true

  # Optional: avoid duplicates within a brewery
  validates :name, uniqueness: { scope: :brewery_id }
end
