<?php

namespace App\Controller;

use App\Entity\Hackathon;
use App\Repository\HackathonRepository;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Exception\BadRequestException;
use Symfony\Component\HttpFoundation\JsonResponse;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Attribute\Route;
use Symfony\Component\Serializer\SerializerInterface;

final class HackathonController extends AbstractController
{
    #[Route('/api/hackathonHTML/{id}', name: 'hackathon_show')]
    public function show(EntityManagerInterface $entityManager, int $id): Response

    {
        $hackathon = $entityManager->getRepository(Hackathon::class)->find($id);

        if (!$hackathon) {
            throw $this->createNotFoundException(
                'No hackathon found for id ' . $id
            );
        }

        return new Response('Check out this great hackathon: ' . $hackathon->getId());
    }

    #[Route('/api/hackathon/{id}', name: 'hackathon_show_JSON')]
    public function showJSON(EntityManagerInterface $entityManager, int $id, SerializerInterface $serializer): JsonResponse
    {
        $hackathon = $entityManager->getRepository(Hackathon::class)->find($id);

        if (!$hackathon) {
            throw $this->createNotFoundException(
                'No hackathon found for id ' . $id
            );
        }

        $jsonContent = $serializer->serialize($hackathon, 'json', ['groups' => ['hackathon-view', 'organisateur-view']]);

        return JsonResponse::fromJsonString($jsonContent);
    }

    #[Route('/api/hackathon', name: 'hackathon_post_JSON', methods: ['POST'])]
    public function postJSON(Request $request, EntityManagerInterface $entityManager, SerializerInterface $serializer): JsonResponse
    {
        $jsonData = $request->getContent();

        if ('json' !== $request->getContentTypeFormat()) {

            throw new BadRequestException('Unsupported content format');
        }

        $hackathon = $serializer->deserialize($jsonData, Hackathon::class, 'json');
        $entityManager->persist($hackathon);
        $entityManager->flush();

        return $this->json($hackathon, 201, [], [
            'groups' => ['hackathon-view', 'organisateur-view']
        ]);
    }
}
