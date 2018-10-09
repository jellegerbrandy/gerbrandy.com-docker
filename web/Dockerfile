FROM python:2
ENV PYTHONUNBUFFERED 1
RUN apt-get update
RUN apt-get install cron -y
RUN apt-get install gettext -y

RUN mkdir /site
WORKDIR /site

COPY eggs /site/eggs
COPY src /site/src
COPY apps /site/apps
COPY user_media /site/user_media
COPY bootstrap.py /site/
COPY base.cfg /site/
COPY versions.cfg /site/
COPY pandora.cfg /site/
COPY django_settings.template /site/
COPY development.cfg /site/
COPY project /site/project



RUN python bootstrap.py -c pandora.cfg --setuptools-version=33.1.1
RUN bin/buildout  -Nvvvvv -c development.cfg
RUN mkdir -p /site/var/log/
