<?php

namespace App\Controller;

use App\Entity\Participant;
use App\Repository\ParticipantRepository;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Exception\BadRequestException;
use Symfony\Component\HttpFoundation\JsonResponse;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Attribute\Route;
use Symfony\Component\Serializer\SerializerInterface;

final class ParticipantController extends AbstractController
{
    #[Route('api/participant/{id}', name: 'app_participant', methods: ['GET'])]
    public function getOne(EntityManagerInterface $entityManager, int $id, SerializerInterface $serializer): JsonResponse
    {
        $participant = $entityManager->getRepository(Participant::class)->find($id);

        if (!$participant) {
            throw $this->createNotFoundException(
                'No hackathon found for id ' . $id
            );
        }

        $jsonContent = $serializer->serialize($participant, 'json');

        return JsonResponse::fromJsonString($jsonContent);
    }

    #[Route('/api/participants/', name: 'list_participant')]
    public function list(Request $req, ParticipantRepository $repo): JsonResponse
    {

        $page = max(1, (int)$req->query->get('page', 1));

        $size = min(100, max(1, (int)$req->query->get('size', 20)));

        $res = $repo->findAllPaginated($page, $size);

        // Pas de “boucle qui construit du JSON”.

        // On mappe les entités vers des tableaux, et Symfony fait le JSON.

        return $this->json([

            'items' => array_map([$this, 'toArray'], $res['items']),

            'page'  => $page,

            'size'  => $size,

            'total' => $res['total'],

        ]);
    }

    private function toArray(Participant $p): array
    {

        return [

            'id' => $p->getId(),

            'nom' => $p->getNom(),

            'prenom' => $p->getPrenom(),

            'email' => $p->getEmail(),

            'telephone' => $p->getTelephone(),

            'dateNaissance' => $p->getDateNaissance()?->format('Y-m-d'),

            'lienPortefolio' => $p->getLienPortfolio(),

        ];
    }

    #[Route('/api/participant/', name: 'create_participant', methods: ['POST'])]
    public function create(
        Request $request,
        SerializerInterface $serializer,
        EntityManagerInterface $entityManager
    ): JsonResponse {
        if ('json' !== $request->getContentTypeFormat()) {
            throw new BadRequestException('Unsupported content format, expected JSON');
        }

        $jsonData = $request->getContent();

        // Try to deserialize, catch JSON or mapping errors
        try {
            $participant = $serializer->deserialize($jsonData, Participant::class, 'json');
        } catch (\Exception $e) {
            return $this->json(['error' => 'Invalid JSON data'], 400);
        }

        // Check if email already exists
        $existing = $entityManager->getRepository(Participant::class)
            ->findOneBy(['email' => $participant->getEmail()]);

        if ($existing) {
            return $this->json(['error' => 'Email already used'], 409);
        }

        // Persist and flush new participant
        $entityManager->persist($participant);
        $entityManager->flush();

        return $this->json($participant, 201);
    }

    #[Route('/api/participant/{id}', name: 'modify_participant', methods: ['PUT'])]
    public function modify(Request $request, SerializerInterface $serializer, EntityManagerInterface $entityManager, int $id): JsonResponse {
        if ('json' !== $request->getContentTypeFormat()) {
            throw new BadRequestException('Unsupported content format, expected JSON');
        }

        // Find existing participant
        $existingParticipant = $entityManager->getRepository(Participant::class)->find($id);

        if (!$existingParticipant) {
            return $this->json(['error' => 'Participant not found'], 404);
        }

        $jsonData = $request->getContent();

        try {
            // Deserialize JSON into the existing participant object
            // This updates the existing participant instead of creating a new one
            $serializer->deserialize($jsonData, Participant::class, 'json', ['object_to_populate' => $existingParticipant]);
        } catch (\Exception $e) {
            return $this->json(['error' => 'Invalid JSON data'], 400);
        }

        // Check if new email is already used by another participant
        $email = $existingParticipant->getEmail();
        $otherParticipant = $entityManager->getRepository(Participant::class)
            ->findOneBy(['email' => $email]);

        if ($otherParticipant && $otherParticipant->getId() !== $id) {
            return $this->json(['error' => 'Email already used'], 409);
        }

        // Persist changes
        $entityManager->flush();

        return $this->json($existingParticipant, 200);
    }

    #[Route('/api/participant/{id}', name: 'delete_participant', methods: ['DELETE'])]
    public function delete(EntityManagerInterface $entityManager, int $id): JsonResponse {
        $existingParticipant = $entityManager->getRepository(Participant::class)->find($id);

        if (!$existingParticipant) {
            return $this->json(['error' => 'Participant not found'], 404);
        }

        $entityManager->remove($existingParticipant);
        $entityManager->flush();

        return $this->json(['message' => 'Participant deleted'], 204);
    }

}
