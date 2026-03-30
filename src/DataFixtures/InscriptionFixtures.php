<?php

namespace App\DataFixtures;

use App\Entity\Equipe;
use App\Entity\Hackathon;
use App\Entity\Inscription;
use App\Entity\Participant;
use Doctrine\Bundle\FixturesBundle\Fixture;
use Doctrine\Common\DataFixtures\DependentFixtureInterface;
use Doctrine\Persistence\ObjectManager;

class InscriptionFixtures extends Fixture implements DependentFixtureInterface
{
    public const INSCRIPTION_COUNT = ParticipantFixtures::PARTICIPANT_COUNT - 1;

    public function load(ObjectManager $manager): void
    {
        for ($i = 0; $i < self::INSCRIPTION_COUNT; $i++) {
            $inscription = new Inscription();

            $now = new \DateTime();
            $inscription->setDate($now);
            $inscription->setCompetence('Compétence ' . $i);

            // Lier un hackathon obligatoire
            $hackId = random_int(0, HackathonFixtures::HACKATHON_COUNT - 1);
            $hackathon = $this->getReference('hackathon' . $hackId, Hackathon::class);
            $inscription->setHackathon($hackathon);

            // Lier un participant obligatoire
            $participantId = random_int(0, ParticipantFixtures::PARTICIPANT_COUNT - 1);
            $participant = $this->getReference('participant' . $participantId, Participant::class);
            $inscription->setIdParticipant($participant);

            // Lier une équipe (nullable dans ta relation, donc possible null, mais on l’assigne pour être consistant)
            $equipeId = random_int(0, EquipeFixtures::EQUIPE_COUNT - 1);
            $equipe = $this->getReference('equipe' . $equipeId, Equipe::class);
            $inscription->setIdEquipe($equipe);

            $manager->persist($inscription);
            $this->addReference('inscription' . $i, $inscription);
        }

        $manager->flush();
    }

    public function getDependencies(): array
    {
        return [
            HackathonFixtures::class,
            ParticipantFixtures::class,
            EquipeFixtures::class,
        ];
    }
}
