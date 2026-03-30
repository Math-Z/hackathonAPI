<?php

namespace App\DataFixtures;

use App\Entity\Participant;
use Doctrine\Bundle\FixturesBundle\Fixture;
use Doctrine\Persistence\ObjectManager;

class ParticipantFixtures extends Fixture
{
    public const PARTICIPANT_COUNT = 100;

    public function load(ObjectManager $manager): void
    {
        for ($i = 0; $i < self::PARTICIPANT_COUNT; $i++) {
            $participant = new Participant();

            $participant->setNom('participant' . $i);
            $participant->setPrenom('prenom' . $i);
            $participant->setEmail('part' . $i . '@example.com');
            $participant->setTelephone('+33 6 12 34 56 78');
            $participant->setDateNaissance(new \DateTime('1998-09-08')); // valide pour > 16 ans
            $participant->setLienPortfolio('https://portfolio' . $i . '.com');

            $manager->persist($participant);
            $this->addReference('participant' . $i, $participant);
        }

        $manager->flush();
    }
}
