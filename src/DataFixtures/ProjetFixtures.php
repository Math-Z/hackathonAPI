<?php

namespace App\DataFixtures;

use App\Entity\Hackathon;
use App\Entity\Projet;
use Doctrine\Bundle\FixturesBundle\Fixture;
use Doctrine\Common\DataFixtures\DependentFixtureInterface;
use Doctrine\Persistence\ObjectManager;

class ProjetFixtures extends Fixture implements DependentFixtureInterface
{
    public const PROJET_COUNT = 10;

    public function load(ObjectManager $manager): void
    {
        for ($i = 0; $i < self::PROJET_COUNT; $i++) {
            $projet = new Projet();

            // Choisir un hackathon existant
            $hackId = random_int(0, HackathonFixtures::HACKATHON_COUNT - 1);
            $hackathon = $this->getReference('hackathon' . $hackId, Hackathon::class);
            $projet->setHackathon($hackathon);

            // Champs optionnels / facultatifs
            $projet->setDescription('Description du projet ' . $i);
            $projet->setRetenu(false);

            $manager->persist($projet);
            $this->addReference('projet' . $i, $projet);
        }

        $manager->flush();
    }

    public function getDependencies(): array
    {
        return [
            HackathonFixtures::class,
        ];
    }
}
