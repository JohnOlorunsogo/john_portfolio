import '../models/models.dart';
import 'portfolio_repository.dart';

/// Static implementation of PortfolioRepository with John Olorunsogo's resume data.
class StaticPortfolioRepository implements PortfolioRepository {
  @override
  Future<PersonalInfo> getPersonalInfo() async {
    return const PersonalInfo(
      name: 'John Olorunsogo',
      tagline: 'Cloud-Native Software Engineer',
      summary:
          'Bridging the gap between Mobile (Flutter) and Infrastructure '
          '(Kubernetes, GCP, Azure). Global Grand Prize Winner at Huawei ICT '
          'Competition. Specializing in building high-availability systems '
          'that scale.',
      resumeUrl: 'https://johnolorunsogo.dev/resume.pdf',
      profilePhotoUrl: 'https://avatars.githubusercontent.com/johnolorunsogo',
      email: 'john@olorunsogo.dev',
      githubLink: 'https://github.com/johnolorunsogo',
      linkedinLink: 'https://linkedin.com/in/johnolorunsogo',
    );
  }

  @override
  Future<List<Skill>> getSkills() async {
    return const [
      // Cloud & DevOps
      Skill(
        id: 'skill_1',
        category: 'Cloud & DevOps',
        skillName: 'Kubernetes',
        proficiency: 90,
        iconName: 'kubernetes',
      ),
      Skill(
        id: 'skill_2',
        category: 'Cloud & DevOps',
        skillName: 'Google Cloud Platform',
        proficiency: 85,
        iconName: 'gcp',
      ),
      Skill(
        id: 'skill_3',
        category: 'Cloud & DevOps',
        skillName: 'Microsoft Azure',
        proficiency: 85,
        iconName: 'azure',
      ),
      Skill(
        id: 'skill_4',
        category: 'Cloud & DevOps',
        skillName: 'Docker',
        proficiency: 92,
        iconName: 'docker',
      ),
      Skill(
        id: 'skill_5',
        category: 'Cloud & DevOps',
        skillName: 'Ansible',
        proficiency: 80,
        iconName: 'ansible',
      ),
      Skill(
        id: 'skill_6',
        category: 'Cloud & DevOps',
        skillName: 'Terraform',
        proficiency: 78,
        iconName: 'terraform',
      ),
      Skill(
        id: 'skill_7',
        category: 'Cloud & DevOps',
        skillName: 'CI/CD Pipelines',
        proficiency: 88,
        iconName: 'cicd',
      ),
      // Mobile & Languages
      Skill(
        id: 'skill_8',
        category: 'Mobile & Languages',
        skillName: 'Flutter',
        proficiency: 95,
        iconName: 'flutter',
      ),
      Skill(
        id: 'skill_9',
        category: 'Mobile & Languages',
        skillName: 'Dart',
        proficiency: 95,
        iconName: 'dart',
      ),
      Skill(
        id: 'skill_10',
        category: 'Mobile & Languages',
        skillName: 'Python',
        proficiency: 85,
        iconName: 'python',
      ),
      Skill(
        id: 'skill_11',
        category: 'Mobile & Languages',
        skillName: 'JavaScript/TypeScript',
        proficiency: 80,
        iconName: 'typescript',
      ),
      Skill(
        id: 'skill_12',
        category: 'Mobile & Languages',
        skillName: 'Go',
        proficiency: 70,
        iconName: 'go',
      ),
      // Backend & Database
      Skill(
        id: 'skill_13',
        category: 'Backend & Database',
        skillName: 'Firebase',
        proficiency: 90,
        iconName: 'firebase',
      ),
      Skill(
        id: 'skill_14',
        category: 'Backend & Database',
        skillName: 'FastAPI',
        proficiency: 85,
        iconName: 'fastapi',
      ),
      Skill(
        id: 'skill_15',
        category: 'Backend & Database',
        skillName: 'PostgreSQL',
        proficiency: 82,
        iconName: 'postgresql',
      ),
      Skill(
        id: 'skill_16',
        category: 'Backend & Database',
        skillName: 'MongoDB',
        proficiency: 78,
        iconName: 'mongodb',
      ),
    ];
  }

  @override
  Future<List<Experience>> getExperiences() async {
    return [
      Experience(
        id: 'exp_1',
        company: 'NIHUB',
        role: 'Flutter Engineer',
        startDate: DateTime(2023, 6),
        endDate: null,
        isCurrent: true,
        highlightStat: '25% Uptime Improvement',
        descriptionPoints: const [
          'Architected and deployed high-availability mobile applications serving 10,000+ users',
          'Implemented cloud-native solutions using Kubernetes and GCP, achieving 25% uptime improvement',
          'Led migration from monolithic architecture to microservices, reducing deployment time by 40%',
          'Established CI/CD pipelines with automated testing, improving team velocity by 30%',
        ],
      ),
      Experience(
        id: 'exp_2',
        company: 'J.P. Morgan',
        role: 'Software Engineer Intern',
        startDate: DateTime(2023, 1),
        endDate: DateTime(2023, 5),
        isCurrent: false,
        descriptionPoints: const [
          'Developed internal authentication application using Flutter and Firebase',
          'Collaborated with cross-functional teams to implement secure SSO solutions',
          'Optimized API response times by 35% through query optimization',
          'Participated in code reviews and agile ceremonies',
        ],
      ),
    ];
  }

  @override
  Future<List<Project>> getProjects() async {
    return const [
      Project(
        id: 'proj_1',
        title: 'Gamified Learning App',
        techStack: ['Flutter', 'Firebase', 'FastAPI', 'Docker'],
        description:
            'An interactive mobile learning platform with gamification '
            'elements, real-time progress tracking, and social features. '
            'Serves 5,000+ active learners.',
        githubUrl: 'https://github.com/johnolorunsogo/gamified-learning',
        liveUrl:
            'https://play.google.com/store/apps/details?id=com.gamifiedlearn',
        thumbnailUrl:
            'https://storage.googleapis.com/portfolio/gamified-learning.png',
        type: 'Mobile',
      ),
      Project(
        id: 'proj_2',
        title: 'Internal Auth System',
        techStack: ['Flutter', 'Firebase Auth', 'Python', 'OAuth 2.0'],
        description:
            'Enterprise-grade authentication system with SSO, MFA, '
            'and role-based access control. Deployed across 3 organizations.',
        githubUrl: null,
        liveUrl: null,
        thumbnailUrl:
            'https://storage.googleapis.com/portfolio/auth-system.png',
        type: 'Enterprise',
      ),
      Project(
        id: 'proj_3',
        title: 'Campus Navigation',
        techStack: ['Flutter', 'Google Maps API', 'Bluetooth Beacons', 'IoT'],
        description:
            'Indoor/outdoor navigation app using Bluetooth beacons '
            'for precise indoor positioning. Features AR wayfinding and '
            'accessibility routes.',
        githubUrl: 'https://github.com/johnolorunsogo/campus-nav',
        liveUrl: null,
        thumbnailUrl: 'https://storage.googleapis.com/portfolio/campus-nav.png',
        type: 'IoT',
      ),
      Project(
        id: 'proj_4',
        title: 'K8s Cluster Orchestrator',
        techStack: ['Go', 'Kubernetes', 'Terraform', 'Prometheus'],
        description:
            'Custom Kubernetes operator for automated cluster scaling '
            'and resource optimization. Reduced cloud costs by 20%.',
        githubUrl: 'https://github.com/johnolorunsogo/k8s-orchestrator',
        liveUrl: null,
        thumbnailUrl:
            'https://storage.googleapis.com/portfolio/k8s-orchestrator.png',
        type: 'Infrastructure',
      ),
      Project(
        id: 'proj_5',
        title: 'Cloud Cost Analyzer',
        techStack: ['Python', 'GCP', 'Azure', 'React', 'D3.js'],
        description:
            'Multi-cloud cost analysis dashboard with predictive '
            'analytics and optimization recommendations.',
        githubUrl: 'https://github.com/johnolorunsogo/cloud-cost-analyzer',
        liveUrl: 'https://cloud-analyzer.johnolorunsogo.dev',
        thumbnailUrl:
            'https://storage.googleapis.com/portfolio/cloud-analyzer.png',
        type: 'Infrastructure',
      ),
    ];
  }

  @override
  Future<List<Certification>> getCertifications() async {
    return const [
      Certification(
        id: 'cert_1',
        name: 'Huawei ICT Competition - Global Grand Prize',
        issuer: 'Huawei',
        imageUrl:
            'https://storage.googleapis.com/portfolio/huawei-grand-prize.png',
        year: 2023,
        isGrandPrize: true,
      ),
      Certification(
        id: 'cert_2',
        name: 'Azure AI Fundamentals (AI-900)',
        issuer: 'Microsoft',
        imageUrl: 'https://storage.googleapis.com/portfolio/azure-ai-900.png',
        year: 2023,
      ),
      Certification(
        id: 'cert_3',
        name: 'Associate Cloud Engineer',
        issuer: 'Google Cloud',
        imageUrl: 'https://storage.googleapis.com/portfolio/gcp-ace.png',
        year: 2023,
      ),
      Certification(
        id: 'cert_4',
        name: 'HCIA-Cloud Computing',
        issuer: 'Huawei',
        imageUrl: 'https://storage.googleapis.com/portfolio/hcia-cloud.png',
        year: 2022,
      ),
      Certification(
        id: 'cert_5',
        name: 'Kubernetes Administrator (CKA)',
        issuer: 'CNCF',
        imageUrl: 'https://storage.googleapis.com/portfolio/cka.png',
        year: 2023,
      ),
    ];
  }

  @override
  Future<void> submitContactMessage(ContactMessage message) async {
    // Instant success for static site
  }
}
