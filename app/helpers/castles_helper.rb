module CastlesHelper
  PHOTOS = {
    ["Луцький замок", "Луцьк"] => {
      path: "/castle-photos/lutsk.jpg",
      author: "Sasha India",
      source: "https://commons.wikimedia.org/wiki/File:Lubart%27s_Castle_(Lutsk%2C_Ukraine)_(26099505504).jpg",
      license: "https://creativecommons.org/licenses/by/2.0/"
    },
    ["Ужгородський замок", "Ужгород"] => {
      path: "/castle-photos/uzhhorod.jpg",
      author: "Vasyl Haborets",
      source: "https://commons.wikimedia.org/wiki/File:Uzhhorod-castle-main-building.jpg",
      license: "https://creativecommons.org/licenses/by-sa/4.0/"
    },
    ["Замок Паланок", "Мукачево"] => {
      path: "/castle-photos/palanok.jpg",
      author: "alexjourba",
      source: "https://commons.wikimedia.org/wiki/File:Palanok.jpg",
      license: "https://creativecommons.org/licenses/by-sa/3.0/"
    }
  }.freeze

  def castle_photo(castle)
    return { path: photo_castle_path(castle) } if castle.photo_reference
    PHOTOS[[castle.name, castle.location]]
  end
end
