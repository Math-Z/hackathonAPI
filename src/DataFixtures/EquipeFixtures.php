<?php


namespace App\DataFixtures;

use App\Entity\Equipe;
use App\Entity\Projet;
use Doctrine\Bundle\FixturesBundle\Fixture;
use Doctrine\Common\DataFixtures\DependentFixtureInterface;
use Doctrine\Persistence\ObjectManager;

class EquipeFixtures extends Fixture implements DependentFixtureInterface
{
    public const EQUIPE_COUNT = 5;

    public function load(ObjectManager $manager): void
    {
        for ($i = 0; $i < self::EQUIPE_COUNT; $i++) {
            $equipe = new Equipe();

            $equipe->setNom('equipe' . $i);
            $equipe->setLienPrototype('https://prototype.equipe' . $i . '.com');

            // 🔗 Lier un projet existant
            $projetId = random_int(0, ProjetFixtures::PROJET_COUNT - 1);
            $projet = $this->getReference('projet' . $projetId, Projet::class);
            $equipe->setProjet($projet);

            $manager->persist($equipe);
            $this->addReference('equipe' . $i, $equipe);
        }

        $manager->flush();
    }

    public function getDependencies(): array
    {
        return [
            ProjetFixtures::class
        ];
    }
}
