<?php

namespace App\DataFixtures;

use App\Entity\Hackathon;
use App\Entity\Organisateur;
use Doctrine\Bundle\FixturesBundle\Fixture;
use Doctrine\Persistence\ObjectManager;
use Doctrine\Common\DataFixtures\DependentFixtureInterface;

class HackathonFixtures extends Fixture implements DependentFixtureInterface
{
    public const HACKATHON_COUNT = 5;

    public function load(ObjectManager $manager): void
    {
        for ($i = 0; $i < self::HACKATHON_COUNT; $i++) {
            $hackathon = new Hackathon();

            $now = new \DateTime();
            $end = (clone $now)->modify('+2 days');
            $hackathon->setDateHeureDebut($now);
            $hackathon->setDateHeureFin($end);

            // Champs obligatoires
            $hackathon->setLieu('Lieu ' . $i);
            $hackathon->setVille('Ville ' . $i);
            $hackathon->setTheme('Thème ' . $i);

            $orgId = random_int(0, OrganisateurFixtures::ORG_COUNT);
            $organisateur = $this->getReference('organisateur' . $orgId, Organisateur::class);
            $hackathon->setOrganisateur($organisateur);

            $manager->persist($hackathon);
            $this->addReference('hackathon' . $i, $hackathon);
        }

        $manager->flush();
    }

    public function getDependencies(): array
    {
        return [
            OrganisateurFixtures::class,
        ];
    }
}
