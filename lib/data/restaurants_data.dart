import '../models/restaurant_model.dart';
import '../models/hint_model.dart';
import '../models/product_model.dart';

/// البيانات الثابتة للمطاعم في البلدة القديمة في نابلس
class RestaurantsData {
  static List<RestaurantModel> get restaurants => [
        RestaurantModel(
          id: '1',
          name: 'ابو حربي التيتي حلاوة زلابية',
          description:
              'محل حلويات شعبي قديم بالبلدة القديمة بنابلس، مشهور بالحلاوة والزلابية الطازجة يوميًا.',
          latitude: 32.2218,
          driveUrl: "https://drive.google.com/file/d/1CWAllL0AA12agdV2gWchJv5Jev9-Cz-Y/view",
          longitude: 35.2598,
          thumbnail: 'https://image2url.com/images/1766169357662-11a8ece2-1453-4c57-9210-c73cf0fda887.jpeg',
          category: 'حلاوة زلابية',
          badge: 'عرض اليوم',
          hints: [
            HintModel(
              startSecond: 15,
              endSecond: 22,
              x: 30.0,
              y: 40.0,
              hintText: 'زلابية بالخبز',
              qas: [
                HintQaModel(
                  question: 'ما هي الزلابية؟',
                  answer: 'الزلابية هي حلوى شعبية نابلسية تقليدية تُحضّر من العجين المقلي وتُقدم مع الحلاوة (طحينة حلوة) وخبز طازج، وتعتبر من أشهر الحلويات الشعبية في البلدة القديمة بنابلس.',
                ),
                HintQaModel(
                  question: 'هل الزلابية تُحضّر يومياً؟',
                  answer: 'نعم، نُحضّر الزلابية والحلاوة طازجة يومياً لضمان أفضل مذاق وجودة لزبائننا الكرام.',
                ),
                HintQaModel(
                  question: 'كيف تُقدم الزلابية؟',
                  answer: 'تُقدم الزلابية مع الحلاوة الطحينية والخبز الطازج، ويمكن طلبها بكميات مختلفة حسب الرغبة.',
                ),
                HintQaModel(
                  question: 'هل يمكن طلبها للتوصيل؟',
                  answer: 'نعم، يمكنكم طلب الزلابية والحلاوة للتوصيل، ننصح بتناولها ساخنة للحصول على أفضل تجربة.',
                ),
              ],
            ),
          ],
          products: [
            ProductModel(
              id: 'p1',
              name: 'كنافة بالجبن',
              description: 'كنافة نابلسية تقليدية مع جبنة عكاوي',
              price: 25.0,
              imageUrl: 'https://tse4.mm.bing.net/th/id/OIP.M6N3IHD_lxZqHK3UaD-K6QHaFB?pid=Api&P=0&h=220',
            ),
            ProductModel(
              id: 'p2',
              name: 'كنافة بالقشطة',
              description: 'كنافة نابلسية مع قشطة طبيعية',
              price: 28.0,
              imageUrl: 'https://via.placeholder.com/200x200?text=كنافة+بالقشطة',
            ),
          ],
        ),
        RestaurantModel(
          id: '2',
          name: 'حلويات الاقصى',
          description:
              'محل حلويات الأقصى بالبلدة القديمة بنابلس يقدم كنافة خشنة تقليدية يدوية الصنع، طازجة دائماً، ومغطاة بالقشطة أو الفستق، بمذاق نابلسي أصيل يجمع بين الملمس الخشن والحلاوة المتوازنة.',
          latitude: 32.2215,
          driveUrl: "https://drive.google.com/file/d/1CFyA05SYaVQ0xlMzcHluKQGWRWYvKiN5/view",
          longitude: 35.2603,
          thumbnail: 'https://image2url.com/images/1766169285779-ba77157c-bb59-4d05-a7b4-be3801456e8a.jpeg',
          category: 'حلويات',
          badge: 'خصم 20%',
          hints: [
            HintModel(
              startSecond: 20,
              endSecond: 30,
              x: 50.0,
              y: 30.0,
              hintText: 'كنافة خشنة تقليدية',
              qas: [
                HintQaModel(
                  question: 'ما هي الكنافة الخشنة؟',
                  answer: 'الكنافة الخشنة هي كنافة نابلسية تقليدية بقطع كبيرة وخشنة، تُحضّر يدوياً من عجينة الكنافة الطازجة، وتتميز بقوام مقرمش وملمس خاص يجعلها مختلفة عن الكنافة الناعمة.',
                ),
                HintQaModel(
                  question: 'بماذا تُقدم الكنافة الخشنة؟',
                  answer: 'تُقدم الكنافة الخشنة مع القشطة الطبيعية أو الفستق الحلبي، ويمكن طلبها مع كلا الخيارين حسب الرغبة.',
                ),
                HintQaModel(
                  question: 'هل تُحضّر الكنافة يومياً؟',
                  answer: 'نعم، جميع أنواع الكنافة تُحضّر يومياً طازجة في الصباح لضمان أفضل نكهة وجودة لزبائننا الكرام.',
                ),
                HintQaModel(
                  question: 'ما الفرق بين الكنافة الخشنة والناعمة؟',
                  answer: 'الكنافة الخشنة لها قطع كبيرة وملمس مقرمش، بينما الناعمة ذات قطع صغيرة وناعمة. كلاهما طيب ومشهور في نابلس!',
                ),
              ],
            ),
          ],
          products: [
          ],
        ),
        RestaurantModel(
          id: '3',
          name: 'حلويات الاقصى',
          driveUrl: "https://drive.google.com/file/d/1x94DLj_smXmFKk-ieCTvaxr4QMiqHV_d/view?pli=1",
          description:
              'محل حلويات الأقصى بالبلدة القديمة بنابلس يقدم كنافة ناعمة تقليدية يدوية الصنع، طازجة دائماً، ومغطاة بالقشطة أو الفستق، بمذاق نابلسي أصيل يجمع بين النعومة والحلاوة المتوازنة.',
          latitude: 32.2212,
          longitude: 35.2612,
          thumbnail: 'https://image2url.com/images/1766169258798-1af2fe13-c6ac-4145-8b20-fb964de9ceac.jpeg',
          category: 'حلويات',
          hints: [
            HintModel(
              startSecond: 20,
              endSecond: 35,
              x: 40.0,
              y: 60.0,
              hintText: 'كنافة ناعمة تقليدية',
              qas: [
                HintQaModel(
                  question: 'ما هي الكنافة الناعمة؟',
                  answer: 'الكنافة الناعمة هي كنافة نابلسية تقليدية بقطع صغيرة وناعمة، تُحضّر يدوياً من عجينة الكنافة الطازجة، وتتميز بنعومة في القوام تجعلها سهلة الأكل.',
                ),
                HintQaModel(
                  question: 'بماذا تُقدم الكنافة الناعمة؟',
                  answer: 'تُقدم الكنافة الناعمة مع القشطة الطبيعية أو الفستق الحلبي المطحون، ويمكن طلبها بكميات مختلفة حسب الرغبة.',
                ),
                HintQaModel(
                  question: 'هل يمكن طلب الكنافة للتوصيل؟',
                  answer: 'نعم، يمكن طلب الكنافة للتوصيل. ننصح بتناولها ساخنة للحصول على أفضل تجربة.',
                ),
                HintQaModel(
                  question: 'ما هي مكونات الكنافة؟',
                  answer: 'الكنافة تُحضّر من عجينة الكنافة الطازجة، السمن البلدي، السكر، والقشطة أو الفستق. جميع المكونات طبيعية وطازجة.',
                ),
              ],
            ),
          ],
          products: [
            ProductModel(
              id: 'p5',
              name: 'منسف لحم',
              description: 'منسف تقليدي مع لحم طري وأرز',
              price: 45.0,
              imageUrl: 'https://kitchen.sayidaty.net/uploads/small/70/70efdf2ec9b086079795c442636b55fb_w750_h500.JPG',
            ),
            ProductModel(
              id: 'p6',
              name: 'منسف دجاج',
              description: 'منسف مع دجاج مشوي',
              price: 35.0,
              imageUrl: 'https://img-global.cpcdn.com/recipes/7154b3f97e538986/1200x630cq70/photo.jpg',
            ),
          ],
        ),
        RestaurantModel(
          id: '4',
          name: 'مطعم فلافل عجعج',
          driveUrl: "https://drive.google.com/drive/folders/1KieNJozp2rvqmbTSLPxHfG6z89xXtx4x",
          description:
              'يقدم هذا المكان بالبلدة القديمة بنابلس فلافل طازجة ومقرمشة وكبة نابلسية تقليدية محشوة باللحم والمكسرات، محضرة يدوياً، وتُقدم مع صلصة طحينة وخضار طازجة، بنكهات أصيلة لا تُقاوم.',
          latitude: 32.2205,
          longitude: 35.2618,
          thumbnail: 'https://image2url.com/images/1766169223736-9e0871a6-b54d-4c56-b708-9c5bee49ce5d.jpeg',
          category: 'افطار',
          badge: 'الأكثر مشاهدة',
          hints: [
            HintModel(
              startSecond: 18,
              endSecond: 30,
              x: 35.0,
              y: 50.0,
              hintText: 'فلافل طازجة ومقرمشة',
              qas: [
                HintQaModel(
                  question: 'ما هي الفلافل؟',
                  answer: 'الفلافل هي كرات مقلية تُحضّر من الحمص المطحون والبهارات، تُقدم مع الخضار الطازجة وصلصة الطحينة في خبز طازج، من أشهر الأطباق الشعبية في نابلس.',
                ),
                HintQaModel(
                  question: 'هل الفلافل تُحضّر يومياً؟',
                  answer: 'نعم، الفلافل تُحضّر يومياً طازجة من الحمص الطازج والبهارات المختارة بعناية، لضمان أفضل مذاق.',
                ),
                HintQaModel(
                  question: 'ما هي الكبة النابلسية؟',
                  answer: 'الكبة النابلسية هي كبة مقلية محشوة باللحم والمكسرات (الجوز واللوز)، تُحضّر يدوياً وتُقدم مع صلصة خاصة، من أشهر الأطباق التقليدية في نابلس.',
                ),
                HintQaModel(
                  question: 'هل يمكن طلب الفلافل والكبة للتوصيل؟',
                  answer: 'نعم، يمكن طلب الفلافل والكبة للتوصيل. ننصح بتناولها ساخنة للحصول على أفضل نكهة.',
                ),
              ],
            ),
          ],
          products: [
            ProductModel(
              id: 'p7',
              name: 'شاورما لحم',
              description: 'شاورما لحم مع خبز طازج',
              price: 20.0,
              imageUrl: 'https://hsaa.hsobjects.com/h/menuitems/images/012/225/259/5272f0e8ac74eaa0b605ff3be17f8b3d-size1200.jpg',
            ),
            ProductModel(
              id: 'p8',
              name: 'شاورما دجاج',
              description: 'شاورما دجاج مع خبز طازج',
              price: 18.0,
              imageUrl: 'https://i.ytimg.com/vi/tvpUChTYwdw/maxresdefault.jpg',
            ),
          ],
        ),
        RestaurantModel(
          id: '5',
          name: 'حلويات البيك',
          driveUrl: "https://drive.google.com/drive/folders/10L0u5kOFfhvvOaoOt4JCcCpxBFb9ihY9",
          description:
              'يقدم هذا المكان بالبلدة القديمة بنابلس حلويات نابلسية تقليدية مثل الفطير والكنافة والبقلاوة القزحة، جميعها محضرة يدوياً وبمكونات طازجة، بنكهات أصيلة لا تُقاوم.',
          latitude: 32.2207,
          longitude: 35.2599,
          thumbnail: 'https://image2url.com/images/1766169455112-24671c8f-eb18-4ad3-b13c-160b4e3bca6f.jpeg',
          category: 'حلويات',
          hints: [
            HintModel(
              startSecond: 7,
              endSecond: 14,
              x: 45.0,
              y: 55.0,
              hintText: 'حلويات نابلسية تقليدية',
              qas: [
                HintQaModel(
                  question: 'ما هي أنواع الحلويات المتوفرة؟',
                  answer: 'نقدم فطير الكلاج، كنافة، بقلاوة قزحة، ومعمول. جميعها محضرة يدوياً وبمكونات طازجة من أجود الأنواع.',
                ),
                HintQaModel(
                  question: 'ما هو الفطير؟',
                  answer: 'الفطير هو حلوى نابلسية تقليدية تُحضّر من عجينة خاصة وتُحشى بالجوز والفستق، ثم تُخبز حتى تصبح ذهبية ومقرمشة.',
                ),
                HintQaModel(
                  question: 'هل الحلويات تُحضّر يومياً؟',
                  answer: 'نعم، جميع الحلويات تُحضّر يومياً طازجة في الصباح لضمان أفضل نكهة وجودة.',
                ),
                HintQaModel(
                  question: 'هل يمكن طلب الحلويات للتوصيل؟',
                  answer: 'نعم، يمكن طلب جميع أنواع الحلويات للتوصيل. الحلويات تُحفظ في علب خاصة للحفاظ على الطزاجة.',
                ),
              ],
            ),
          ],
          products: [
            ProductModel(
              id: 'p9',
              name: 'فول',
              description: 'فول مع زيت زيتون وليمون',
              price: 8.0,
              imageUrl: 'https://i.ytimg.com/vi/Gkf4ZfC5x60/maxresdefault.jpg',
            ),
            ProductModel(
              id: 'p10',
              name: 'حمص',
              description: 'حمص مع زيت زيتون وطحينة',
              price: 10.0,
              imageUrl: 'https://shoutabkhin.wassfat.com/wp-content/uploads/2019/02/%D8%AD%D9%85%D8%B5_%D8%A8%D8%B7%D8%AD%D9%8A%D9%86%D8%A9_%D8%A7%D9%84%D8%AD%D9%85%D8%B5_%D8%A8%D8%A7%D9%84%D8%B7%D8%AD%D9%8A%D9%86%D8%A9_%D8%B4%D9%88_%D8%B7%D8%A7%D8%A8%D8%AE%D9%8A%D9%86_%D8%A7%D9%84%D9%8A%D9%88%D9%85.jpg',
            ),
          ],
        ),
        RestaurantModel(
          id: '6',
          name: 'قهوة بن العمد',
          driveUrl: "https://drive.google.com/drive/folders/1trginCLiyAoQRTFjucKIFeBUbHdVrp1t",
          description:
              'يقدم هذا المكان بالبلدة القديمة بنابلس قهوة عربية تقليدية محمصة بعناية، بنكهات غنية ورائحة قوية مميزة، لتجربة نابلسية أصيلة لمحبي القهوة.',
          latitude: 32.2203,
          longitude: 35.2610,
          thumbnail: 'https://image2url.com/images/1766169123350-f308df3b-d371-45e4-9183-aca51af31b61.jpeg',
          category: 'أطباق رئيسية',
          badge: 'جديد',
          hints: [
            HintModel(
              startSecond:10,
              endSecond: 26,
              x: 55.0,
              y: 40.0,
              hintText: 'قهوة عربية تقليدية',
              qas: [
                HintQaModel(
                  question: 'ما هي قهوة بن العمد؟',
                  answer: 'قهوة بن العمد هي قهوة عربية تقليدية محمصة بعناية في نابلس، بنكهات غنية ورائحة قوية مميزة، تُقدم بطريقة تقليدية أصيلة.',
                ),
                HintQaModel(
                  question: 'كيف تُحضّر القهوة؟',
                  answer: 'القهوة تُحمص يدوياً بعناية ثم تُطحن طازجة، وتُحضّر بطريقة تقليدية مع الهيل لإعطاء نكهة مميزة.',
                ),
                HintQaModel(
                  question: 'هل يمكن شراء البن الخام؟',
                  answer: 'نعم، يمكن شراء البن المحمص الطازج بكميات مختلفة حسب الرغبة.',
                ),
                HintQaModel(
                  question: 'ما هي أنواع القهوة المتوفرة؟',
                  answer: 'نقدم قهوة سادة، قهوة مع سكر، وقهوة مع هيل. جميعها محمصة يومياً لضمان الطزاجة.',
                ),
              ],
            ),
          ],
          products: [
            ProductModel(
              id: 'p11',
              name: 'مشاوي لحم',
              description: 'مشاوي لحم مع خبز وسلطة',
              price: 40.0,
              imageUrl: 'https://via.placeholder.com/200x200?text=مشاوي+لحم',
            ),
            ProductModel(
              id: 'p12',
              name: 'مشاوي دجاج',
              description: 'مشاوي دجاج مع خبز وسلطة',
              price: 30.0,
              imageUrl: 'https://via.placeholder.com/200x200?text=مشاوي+دجاج',
            ),
          ],
        ),
        RestaurantModel(
          id: '7',
          name: 'فرن النصر العربي الشامي',
          driveUrl: "https://drive.google.com/drive/folders/1trginCLiyAoQRTFjucKIFeBUbHdVrp1t",
          description:
              'يقدم هذا المكان بالبلدة القديمة بنابلس مخبوزات عربية شامية متنوعة مثل النقانق والبيض، الجبنة البيضاء والبطاطا، الجبنة الصفراء والذرة، الزعتر، والصفيحة، جميعها طازجة ومعدّة بنكهات أصيلة.',
          latitude: 32.2200,
          longitude: 35.2601,
          thumbnail: 'https://image2url.com/images/1766169041027-d354b48f-569b-440b-b680-779397fedac9.jpeg',
          category: 'فرن عربي شامي',
          badge: 'جديد',

          hints: [
            HintModel(
              startSecond: 6,
              endSecond: 34,
              x: 55.0,
              y: 40.0,
              hintText: 'مخبوزات شامية طازجة',
              qas: [
                HintQaModel(
                  question: 'ما هي أنواع المخبوزات المتوفرة؟',
                  answer: 'نقدم نقانق وبيض، جبنة بيضاء وبطاطا، جبنة صفراء وذرة، زعتر، وصفيحة. جميعها طازجة ومعدّة يومياً.',
                ),
                HintQaModel(
                  question: 'ما هي الصفيحة؟',
                  answer: 'الصفيحة هي معجنات شامية تُحشى باللحم المفروم والبصل والبهارات، ثم تُخبز حتى تصبح ذهبية ومقرمشة.',
                ),
                HintQaModel(
                  question: 'هل المخبوزات تُحضّر يومياً؟',
                  answer: 'نعم، جميع المخبوزات تُحضّر يومياً طازجة في الصباح لضمان أفضل نكهة وجودة.',
                ),
                HintQaModel(
                  question: 'هل يمكن طلب المخبوزات للتوصيل؟',
                  answer: 'نعم، يمكن طلب جميع المخبوزات للتوصيل. ننصح بتناولها ساخنة للحصول على أفضل طعم.',
                ),
              ],
            ),
          ],
          products: [
            ProductModel(
              id: 'p13',
              name: 'قهوة بن العمد',
              description: 'قهوة بن العمد مع خبز وسلطة',
              price: 40.0,
              imageUrl: 'https://via.placeholder.com/200x200?text=قهوة+بن+العمد',
            ),
          ],
        ),
        RestaurantModel(
          id: '8',
          name: 'عاشور - البلد قديمة السوق الشرقي',
          description: 'يقدم هذا المكان في السوق الشرقي بالبلدة القديمة بنابلس قرص الثوم الطازج المخبوز يومياً، بطعم قوي ورائحة شهية، من أشهر المخبوزات الشعبية المحبوبة عند أهل البلد.',
          latitude: 32.2204,
          longitude: 35.2605,
          driveUrl: "https://drive.google.com/drive/folders/1Nj59EnIwXvIBo1frpZCFmJhV3f5TbMQ2",
          thumbnail: 'https://image2url.com/images/1766169414920-493b57d6-2112-4052-ac02-bdea3a0bbe4b.jpeg',
          category: 'حلويات',
          badge: 'خصم 20%',
          hints: [
            HintModel(
              startSecond: 4,
              endSecond: 16,
              x: 50.0,
              y: 45.0,
              hintText: 'قرص الثوم الطازج',
              qas: [
                HintQaModel(
                  question: 'ما هو قرص الثوم؟',
                  answer: 'قرص الثوم هو خبز مسطح يُحضّر من عجينة طازجة ويُدهن بالثوم المفروم والزيت والزعتر، ثم يُخبز حتى يصبح ذهبياً ومقرمشاً، من أشهر المخبوزات الشعبية في السوق الشرقي بنابلس.',
                ),
                HintQaModel(
                  question: 'هل قرص الثوم يُحضّر يومياً؟',
                  answer: 'نعم، قرص الثوم يُحضّر يومياً طازج في الصباح، بطعم قوي ورائحة شهية مميزة.',
                ),
                HintQaModel(
                  question: 'كيف يُقدم قرص الثوم؟',
                  answer: 'يُقدم قرص الثوم ساخناً مع زيت الزيتون والزعتر، ويمكن طلبه بكميات مختلفة حسب الرغبة.',
                ),
                HintQaModel(
                  question: 'هل يمكن طلب قرص الثوم للتوصيل؟',
                  answer: 'نعم، يمكن طلب قرص الثوم للتوصيل. ننصح بتناوله ساخناً للحصول على أفضل مذاق.',
                ),
              ],
            ),
          ],
          products: [],
        ),
      ];

  /// الحصول على مطعم بالـ ID
  static RestaurantModel? getRestaurantById(String id) {
    try {
      return restaurants.firstWhere((r) => r.id == id);
    } catch (e) {
      return null;
    }
  }

  /// الحصول على مطاعم من نفس الفئة
  static List<RestaurantModel> getRestaurantsByCategory(
      String category, String excludeId) {
    return restaurants
        .where((r) => r.category == category && r.id != excludeId)
        .toList();
  }
}

