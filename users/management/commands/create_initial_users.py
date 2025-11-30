from django.core.management.base import BaseCommand
from users.models import User


class Command(BaseCommand):
    help = 'Create initial admin and test users'

    def handle(self, *args, **options):
        # Create admin user
        if not User.objects.filter(username='admin').exists():
            User.objects.create_superuser(
                username='admin',
                email='admin@example.com',
                password='admin123',
                role='admin'
            )
            self.stdout.write(self.style.SUCCESS(
                'Admin user created: username=admin, password=admin123'
            ))
        else:
            self.stdout.write(self.style.WARNING('Admin user already exists'))

        # Create regular test user
        if not User.objects.filter(username='testuser').exists():
            User.objects.create_user(
                username='testuser',
                email='testuser@example.com',
                password='testpass123',
                role='user'
            )
            self.stdout.write(self.style.SUCCESS(
                'Test user created: username=testuser, password=testpass123'
            ))
        else:
            self.stdout.write(self.style.WARNING('Test user already exists'))
