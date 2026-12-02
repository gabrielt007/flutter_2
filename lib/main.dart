import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const String appTitle = 'Top 5 sitios turísticos de Ecuador - Edición Esmeraldas';
    return MaterialApp(
      title: appTitle,
      home: Scaffold(
        appBar: AppBar(title: const Text(appTitle)),
        body: const SingleChildScrollView(
          child: Column(
            children: [
              //1
              ImageSection(
                image: 'images/P_mompiche.jpg',
              ),
              TitleSection(
                name: 'Mompiche',
                location: 'Ecuador, Esmeraldas',
              ),
              ButtonSection(),
              TextSection(
                description:
                    'Mompiche se encuentra a 400 kilómetros al norte de la capital del Ecuador, Quito. '
                    'Mompiche se encuentra en la costa del Pacífico, sobre la Ruta del Spondylus, '
                    'el camino turístico que recorre el perfil costanero ecuatoriano.',
              ),
              //2
              ImageSection(
                image: 'images/chocó.jpg',
              ),
              TitleSection(
                name: 'Chocó',
                location: 'Ecuador, Esmeraldas',
              ),
              ButtonSection(),
              TextSection(
                description:
                    'Se encuentra ubicado entre las provincias del Carchi y Esmeraldas, tiene la '
                    'particularidad de presentar características únicas por encontrarse influenciado '
                    'por las corrientes de aire costeras y por ser uno de las prolongaciones del '
                    'bosque del Chocó Colombiano caracterizado por presentar un alto endemismo '
                    'tanto animal como vegetal.\n\n'
                    'La zona se caracteriza por su alta biodiversidad, endemismo y belleza escénica '
                    'en un contexto donde la colonización y la explotación de madera avanzan, por '
                    'lo que ha sido catalogada como una de las áreas más biodiversas y amenazadas '
                    'del mundo, por las altas presiones hacia sus recursos naturales.',
              ),
              //3
              ImageSection(
                image: 'images/P_atacames.jpg',
              ),
              TitleSection(
                name: 'Playa de Atacames',
                location: 'Ecuador, Esmeraldas',
              ),
              ButtonSection(),
              TextSection(
                description:
                    'El atractivo turístico en las costas de la provincia de Esmeraldas, '
                    'además de sus playas se debe a la naturaleza exuberante, y a la riqueza '
                    'del folclor negro en sus variadas manifestaciones se añade la gastronomía, '
                    'en donde se puede disfrutar los más exquisitos platos del mar en sus exóticos '
                    'restaurantes que conjugan la arquitectura moderna con las rudimentarias y '
                    'fascinantes aplicaciones del manglar en la decoración, los más conocidos y '
                    'atrativos “parasoles” en donde se pueden tomar cócteles exquisitos como son '
                    'las “caipiriñas”.',
              ),
              //4
              ImageSection(
                image: 'images/P_muisne.jpg',
              ),
              TitleSection(
                name: 'Playa de Muisne',
                location: 'Ecuador, Esmeraldas',
              ),
              ButtonSection(),
              TextSection(
                description:
                    'Imborrables años de leyenda están escondidos en el muelle, en sus calles, en sus veredas.'
                    'Al llegar, el turista percibe la hospitalidad de la gente del lugar que, junto con el' 
                    'calorcito típico costeño, le produce una sensación de ansiedad por conocerlo todo.' 

                    'Uno de los atractivos de los turistas en las tardes es observar la caída de sol que es el' 
                    'deleite de los visitantes, especialmente del extranjero y propios de nuestro cantón.'

                    'Lo que llama la atención al visitante es conocer y disfrutar de su hermosa playa, y para' 
                    'llegar a ella, desde el muelle tiene que recorrer 1800 metros por una vía adoquinada, muy' 
                    'pintoresca, similar a la que también se observa en las vías al Cementerio y a Santa Rosa.',
              ),
              //5
              ImageSection(
                image: 'images/L_cube.jpg',
              ),
              TitleSection(
                name: 'Laguna del Cube',
                location: 'Ecuador, Esmeraldas',
              ),
              ButtonSection(),
              TextSection(
                description:
                    'La Laguna de Cube consta de un ecosistema lacustre formado por un cuerpo de agua estable'
                    'durante todo el año y de una amplia superficie de pantano y zona inundable.'

                    'La Laguna Cube forma parte de los bosques de las estribaciones occidentales de la cordillera' 
                    'costera de Mache; que se encuentran dentro de la Reserva Ecológica Mache-Chindul (REMACH).',
              ),
            ],
          ),  
        ),
      ),
    );
  }
}

class TitleSection extends StatelessWidget {
  const TitleSection({super.key, required this.name, required this.location});

  final String name;
  final String location;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Row(
        children: [
          Expanded(
            /*1*/
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /*2*/
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Text(location, style: TextStyle(color: Colors.grey[500])),
              ],
            ),
          ),
          /*3*/
          Icon(Icons.star, color: Colors.red[500]),
          const Text('41'),
        ],
      ),
    );
  }
}

class ButtonSection extends StatelessWidget {
  const ButtonSection({super.key});

  @override
  Widget build(BuildContext context) {
    final Color color = Theme.of(context).primaryColor;
    return SizedBox(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ButtonWithText(color: color, icon: Icons.call, label: 'CALL'),
          ButtonWithText(color: color, icon: Icons.near_me, label: 'ROUTE'),
          ButtonWithText(color: color, icon: Icons.share, label: 'SHARE'),
        ],
      ),
    );
  }
}

class TextSection extends StatelessWidget {
  const TextSection({super.key, required this.description});

  final String description;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Text(description, softWrap: true),
    );
  }
}


class ButtonWithText extends StatelessWidget {
  const ButtonWithText({
    super.key,
    required this.color,
    required this.icon,
    required this.label,
  });

  final Color color;
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: color),
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: color,
            ),
          ),
        ),
      ],
    );
  }
}

class ImageSection extends StatelessWidget {
  const ImageSection({super.key, required this.image});

  final String image;

  @override
  Widget build(BuildContext context) {
    return Image.asset(image, width: 600, height: 240, fit: BoxFit.cover);
  }
}
