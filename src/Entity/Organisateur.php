<?php

namespace App\Entity;

use ApiPlatform\Metadata\ApiResource;
use App\Repository\OrganisateurRepository;
use Doctrine\Common\Collections\ArrayCollection;
use Doctrine\Common\Collections\Collection;
use Doctrine\ORM\Mapping as ORM;
use Symfony\Component\Serializer\Attribute\Groups;

#[ORM\Entity(repositoryClass: OrganisateurRepository::class)]
#[ApiResource(
    normalizationContext: ['groups' => ['organisateur:read']]
)]
class Organisateur
{
    #[ORM\Id]
    #[ORM\GeneratedValue]
    #[ORM\Column]
    #[Groups(['organisateur:read', 'hackathon:read'])]
    private ?int $id = null;

    #[ORM\Column(length: 255)]
    #[Groups(['organisateur:read', 'hackathon:read'])]
    private ?string $statut = null;

    #[ORM\Column(length: 255)]
    #[Groups(['organisateur:read', 'hackathon:read'])]
    private ?string $nom = null;

    #[ORM\Column(length: 255, nullable: true)]
    #[Groups(['organisateur:read', 'hackathon:read'])]
    private ?string $siteWeb = null;

    #[ORM\Column(length: 255)]
    #[Groups(['organisateur:read', 'hackathon:read'])]
    private ?string $email = null;

    /**
     * @var Collection<int, Hackathon>
     */
    #[ORM\OneToMany(targetEntity: Hackathon::class, mappedBy: 'organisateur')]
    #[Groups(['organisateur:read'])]
    // Notice 'hackathon:read' is missing here. This stops the loop.
    private Collection $hackathons;

    public function __construct()
    {
        $this->hackathons = new ArrayCollection();
    }

    public function getId(): ?int
    {
        return $this->id;
    }

    public function getStatut(): ?string
    {
        return $this->statut;
    }

    public function setStatut(string $statut): static
    {
        $this->statut = $statut;
        return $this;
    }

    public function getNom(): ?string
    {
        return $this->nom;
    }

    public function setNom(string $nom): static
    {
        $this->nom = $nom;
        return $this;
    }

    public function getSiteWeb(): ?string
    {
        return $this->siteWeb;
    }

    public function setSiteWeb(?string $siteWeb): static
    {
        $this->siteWeb = $siteWeb;
        return $this;
    }

    public function getEmail(): ?string
    {
        return $this->email;
    }

    public function setEmail(string $email): static
    {
        $this->email = $email;
        return $this;
    }

    public function getHackathons(): Collection
    {
        return $this->hackathons;
    }

    public function addHackathon(Hackathon $hackathon): static
    {
        if (!$this->hackathons->contains($hackathon)) {
            $this->hackathons->add($hackathon);
            $hackathon->setOrganisateur($this);
        }
        return $this;
    }

    public function removeHackathon(Hackathon $hackathon): static
    {
        if ($this->hackathons->removeElement($hackathon)) {
            if ($hackathon->getOrganisateur() === $this) {
                $hackathon->setOrganisateur(null);
            }
        }
        return $this;
    }
}
