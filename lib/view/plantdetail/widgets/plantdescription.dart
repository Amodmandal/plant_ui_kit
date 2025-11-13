import 'package:flutter/material.dart';

class PlantDescription extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Description",
          style: TextStyle(
              color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold),
        ),
        SizedBox(
          height: 5,
        ),
        Text(
          """Green plants, the quintessential symbols of life, are the verdant architects of Earth's ecosystems. Through the miraculous process of photosynthesis, they harness sunlight to convert carbon dioxide and water into oxygen and glucose, fueling not only their own growth but sustaining myriad forms of life. From towering trees in lush forests to delicate ferns in shaded glens, green plants adorn the planet in a tapestry of hues, providing habitats, food, and oxygen for countless organisms.

Beyond their ecological significance, green plants hold profound cultural and aesthetic value. They inspire artists, poets, and writers, evoking feelings of serenity, renewal, and vitality. From the elegant symmetry of a rose to the wild profusion of a meadow, their beauty captivates and rejuvenates the human spirit.

Moreover, green plants play a crucial role in mitigating climate change by absorbing carbon dioxide from the atmosphere and storing it as biomass. Their preservation is essential for maintaining the delicate balance of our planet's climate and ensuring a sustainable future for generations to come.

In gardens, parks, and wilderness areas, green plants invite exploration and contemplation, offering solace and inspiration in an ever-changing world. They are the silent guardians of life, quietly shaping the landscapes of our planet and enriching our lives in ways both seen and unseen.""",
          style: TextStyle(
              color: Colors.black54,
              fontSize: 14,
              fontWeight: FontWeight.normal),
        ),
      ],
    );
  }
}
