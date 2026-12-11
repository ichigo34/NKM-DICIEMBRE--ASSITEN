# fix_admin.py
import os, django
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'control_asistencia.settings')
django.setup()

from django.contrib.auth import get_user_model

PASSWORD = os.environ.get('ADMIN_PASSWORD')
if not PASSWORD:
    raise SystemExit('Define ADMIN_PASSWORD en el entorno antes de ejecutar este script.')

U = get_user_model()
user = U.objects.filter(username='admin').first()

if user:
    user.set_password(PASSWORD)
    user.is_staff = True
    user.is_superuser = True
    user.save()
    print('OK Usuario admin actualizado')
else:
    user = U.objects.create_superuser('admin', 'admin@nakama.com', PASSWORD)
    print('OK Usuario admin creado')

print(f'Usuario: admin')
print(f'is_staff: {user.is_staff}')
print(f'is_superuser: {user.is_superuser}')
