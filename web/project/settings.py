"""
Django settings for project project.

For more information on this file, see
https://docs.djangoproject.com/en/1.7/topics/settings/

For the full list of settings and their values, see
https://docs.djangoproject.com/en/1.7/ref/settings/
"""

# Build paths inside the project like this: os.path.join(BASE_DIR, ...)
import os
BASE_DIR = os.path.dirname(os.path.dirname(__file__))


# Quick-start development settings - unsuitable for production
# See https://docs.djangoproject.com/en/1.7/howto/deployment/checklist/

# SECURITY WARNING: keep the secret key used in production secret!
SECRET_KEY = '6vuo7g-%(97-(gq0#$m=og*k7j59zj44&&db%asu3k98w7hq#1'

# SECURITY WARNING: don't run with debug turned on in production!
DEBUG = False

TEMPLATE_DEBUG = False

ALLOWED_HOSTS = [
    '*',
    '.gerbrandy.com',
    'localhost',
    '127.0.0.1',
]


# Application definition

INSTALLED_APPS = [
    'localeurl',  # Because the application needs to replace the standard urlresolvers.reverse function, it is important to place it at the top of the list:
    'modeltranslation',
    'gerbrandy',
    'grappelli',
    'django.contrib.admin',
    'django.contrib.auth',
    'django.contrib.contenttypes',
    'django.contrib.sessions',
    'django.contrib.messages',
    'django.contrib.staticfiles',
    'sorl.thumbnail',
    'tinymce',
]

MIDDLEWARE_CLASSES = [
    'django.contrib.sessions.middleware.SessionMiddleware',
    'localeurl.middleware.LocaleURLMiddleware',
    'django.middleware.common.CommonMiddleware',
    'django.middleware.csrf.CsrfViewMiddleware',
    'django.contrib.auth.middleware.AuthenticationMiddleware',
    'django.contrib.auth.middleware.SessionAuthenticationMiddleware',
    'django.contrib.messages.middleware.MessageMiddleware',
    'django.middleware.clickjacking.XFrameOptionsMiddleware',
]

ROOT_URLCONF = 'project.urls'

WSGI_APPLICATION = 'project.wsgi.application'


# Database
# https://docs.djangoproject.com/en/1.7/ref/settings/#databases
DATABASES = {
    'default': {
        'ENGINE': 'django.db.backends.postgresql_psycopg2',  # Add 'postgresql_psycopg2', 'postgresql', 'mysql', 'sqlite3' or 'oracle'.
        'NAME': 'gerbrandy',  # Or path to database file if using sqlite3.
        'USER': 'jelle',  # Not used with sqlite3.
        'HOST': 'db',  #this is where the socket file can be found
        'PORT': '5432',                      # Set to empty string for default. Not used with sqlite3.
    },

}
# Internationalization
# https://docs.djangoproject.com/en/1.7/topics/i18n/

LANGUAGE_CODE = 'en'


#
# We cannot change the order of the languages without messsing up saving in backed
#
LANGUAGES = (
    ('en', 'English'),
    ('it', 'Italiano'),
#     ('nl', 'Nederlands'),
)

TIME_ZONE = 'UTC'

USE_I18N = True

USE_L10N = True

USE_TZ = True


# Static files (CSS, JavaScript, Images)
# https://docs.djangoproject.com/en/1.7/howto/static-files/

STATIC_URL = '/static/'

# for grappelli
# http://readthedocs.org/docs/django-grappelli/en/latest/quickstart.html#installation

GRAPPELLI_ADMIN_TITLE = 'Gerbrandy Admin'
# GRAPPELLI_INDEX_DASHBOARD = 'project.grappelli_dashboard.MyDashboar

STATIC_ROOT = './static'


TINYMCE_DEFAULT_CONFIG = {
#     'plugins': "table,spellchecker,paste,searchreplace",
    'theme': "advanced",
#     'cleanup_on_startup': True,
    'custom_undo_redo_levels': 10,
}
# TINYMCE_SPELLCHECKER = True
# TINYMCE_COMPRESSOR = True


MEDIA_ROOT = os.path.abspath(os.path.join(BASE_DIR, 'user_media'))

# URL that handles the media served from MEDIA_ROOT. Make sure to use a trailing slash.
# Examples: "http://media.lawrence.com/media/", "http://example.com/media/"
MEDIA_URL = '/media/'

# THIS PATH IS RELATIVE TO MEDIA_ROOT
UPLOAD_TO = '.'

MODELTRANSLATION_TRANSLATION_REGISTRY = "gerbrandy.translation"

PREFIX_DEFAULT_LOCALE = False


LOGGING = {
    'version': 1,
    'disable_existing_loggers': False,
    'filters': {
        'require_debug_false': {
            '()': 'django.utils.log.RequireDebugFalse'
        }
    },

    'handlers': {
        'file': {
            'level': 'DEBUG',
            'class': 'logging.FileHandler',
            'filename': os.path.join(BASE_DIR, 'var/log/debug.log'),
        },
        'mail_admins': {
            'level': 'ERROR',
            'filters': ['require_debug_false'],
            'class': 'django.utils.log.AdminEmailHandler'
        },

      'console':{
            'level': 'DEBUG',
            'class': 'logging.StreamHandler',
        },

    },
    'loggers': {
        'django.request': {
            'handlers': ['file', 'console', 'mail_admins'],
            'level': 'DEBUG',
            'propagate': True,
        },
    },
    'loggers': {
        'django': {
            'handlers': ['file', 'console', 'mail_admins'],
            'level': 'DEBUG',
            'propagate': True,
        },
    },

}
