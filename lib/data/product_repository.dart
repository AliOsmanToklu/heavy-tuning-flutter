import 'dart:convert';

import '../models/product.dart';

class ProductRepository {
  const ProductRepository();

  List<Product> loadProducts() {
    final decoded = jsonDecode(_demoProductJson) as Map<String, dynamic>;
    final productList = decoded['products'] as List<dynamic>;

    return productList
        .map((item) => Product.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}

const String _demoProductJson = '''
{
  "products": [
    {
      "id": 1,
      "name": "Coilover Set Pro",
      "brand": "HT Suspension",
      "category": "Suspansiyon",
      "price": 899.99,
      "imageUrl": "https://images.unsplash.com/photo-1619405399517-d7fce0f13302?auto=format&fit=crop&w=1200&q=80",
      "rating": 4.6,
      "description": "Gunluk surus ve performans kullanimina uygun, yukseklik ayarli spor suspansiyon kiti."
    },
    {
      "id": 2,
      "name": "Stage 2 Turbo Kit",
      "brand": "HT Power",
      "category": "Motor",
      "price": 2399.00,
      "imageUrl": "https://images.unsplash.com/photo-1486006920555-c77dcf18193c?auto=format&fit=crop&w=1200&q=80",
      "rating": 4.8,
      "description": "Yuksek tepkili turbo kurulumu; verimli sogutma ve yazilim uyumu sunar."
    },
    {
      "id": 3,
      "name": "Forged Wheel 18in",
      "brand": "StreetRace",
      "category": "Jant",
      "price": 420.00,
      "imageUrl": "https://images.unsplash.com/photo-1503376780353-7e6692767b70?auto=format&fit=crop&w=1200&q=80",
      "rating": 4.4,
      "description": "Daha iyi yol tutus ve sportif gorunum icin hafif dovme jant seti."
    },
    {
      "id": 4,
      "name": "Carbon Spoiler",
      "brand": "AeroLine",
      "category": "Dis Aksam",
      "price": 299.50,
      "imageUrl": "https://images.unsplash.com/photo-1552519507-da3b142c6e3d?auto=format&fit=crop&w=1200&q=80",
      "rating": 4.2,
      "description": "Arka aerodinamik dengeyi iyilestirmek icin tasarlanmis hafif karbon spoiler."
    },
    {
      "id": 5,
      "name": "Big Brake Kit",
      "brand": "BrakeLab",
      "category": "Fren",
      "price": 1199.90,
      "imageUrl": "https://images.unsplash.com/photo-1549399542-7e3f8b79c341?auto=format&fit=crop&w=1200&q=80",
      "rating": 4.7,
      "description": "Daha kisa fren mesafesi icin buyuk diskler ve performans kaliperleri."
    },
    {
      "id": 6,
      "name": "Cold Air Intake",
      "brand": "AirFlux",
      "category": "Motor",
      "price": 189.75,
      "imageUrl": "https://images.unsplash.com/photo-1511919884226-fd3cad34687c?auto=format&fit=crop&w=1200&q=80",
      "rating": 4.3,
      "description": "Hava akis ve gaz tepkisini iyilestirmek icin performans emme kiti."
    },
    {
      "id": 7,
      "name": "Downpipe Performance",
      "brand": "ExFlow",
      "category": "Egzoz",
      "price": 349.00,
      "imageUrl": "https://images.unsplash.com/photo-1489824904134-891ab64532f1?auto=format&fit=crop&w=1200&q=80",
      "rating": 4.5,
      "description": "Turbo geri basincini azaltarak daha iyi gaz tepkisi saglayan downpipe."
    },
    {
      "id": 8,
      "name": "Intercooler Kit",
      "brand": "CoolCore",
      "category": "Motor",
      "price": 679.90,
      "imageUrl": "https://images.unsplash.com/photo-1494905998402-395d579af36f?auto=format&fit=crop&w=1200&q=80",
      "rating": 4.6,
      "description": "Daha dusuk emme sicakligi icin yuksek verimli intercooler kiti."
    },
    {
      "id": 9,
      "name": "Short Shifter",
      "brand": "DriveTech",
      "category": "Ic Aksam",
      "price": 159.50,
      "imageUrl": "https://images.unsplash.com/photo-1511527844068-006b95d162c2?auto=format&fit=crop&w=1200&q=80",
      "rating": 4.1,
      "description": "Daha kisa vites gecis mesafesi ile sportif surus hissi sunar."
    },
    {
      "id": 10,
      "name": "LED Far Seti",
      "brand": "NightVision",
      "category": "Aydinlatma",
      "price": 129.00,
      "imageUrl": "https://images.unsplash.com/photo-1471478331149-c72f17e33c73?auto=format&fit=crop&w=1200&q=80",
      "rating": 4.0,
      "description": "Yuksek gorus acisi ve modern gorunum sunan LED far seti."
    },
    {
      "id": 11,
      "name": "Ayarlanabilir Camber Kit",
      "brand": "TrackLine",
      "category": "Suspansiyon",
      "price": 249.90,
      "imageUrl": "https://images.unsplash.com/photo-1507136566006-cfc505b114fc?auto=format&fit=crop&w=1200&q=80",
      "rating": 4.4,
      "description": "Yol tutusunu optimize etmek icin kamber acisini ayarlamanizi saglar."
    },
    {
      "id": 12,
      "name": "Racing Direksiyon",
      "brand": "GripX",
      "category": "Ic Aksam",
      "price": 219.99,
      "imageUrl": "https://images.unsplash.com/photo-1503736334956-4c8f8e92946d?auto=format&fit=crop&w=1200&q=80",
      "rating": 4.3,
      "description": "Daha iyi kavrama ve sportif kokpit gorunumu icin racing direksiyon."
    }
  ]
}
''';
