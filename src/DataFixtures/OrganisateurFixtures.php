<?php

namespace App\DataFixtures;

use App\Entity\Organisateur;
use Doctrine\Bundle\FixturesBundle\Fixture;
use Doctrine\Persistence\ObjectManager;

class OrganisateurFixtures extends Fixture
{
    public const ORG_COUNT = 3;

    public function load(ObjectManager $manager): void
    {
        for ($i = 0; $i <= self::ORG_COUNT; $i++) {
            $organisateur = new Organisateur();
            $organisateur->setNom('organisateur' . $i);
            $organisateur->setStatut('1');
            $organisateur->setEmail('org' . $i . '@example.com');
            $organisateur->setSiteWeb('https://www.organisateur' . $i . '.com');

            $manager->persist($organisateur);

            $this->addReference('organisateur' . $i, $organisateur);
        }

        $manager->flush();
    }
}
